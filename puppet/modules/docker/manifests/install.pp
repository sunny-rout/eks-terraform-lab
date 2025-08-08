class docker::install {
  package { 'docker':
    ensure => installed,
  }

  service { 'docker':
    ensure => running,
    enable => true,
    require => Package['docker'],
  }
}
