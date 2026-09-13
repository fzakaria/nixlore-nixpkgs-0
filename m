From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/prometheus-exporters: Fix ping
Date: Sun, 13 Sep 2026 17:42:29 +0000
Message-ID: <558164.c5654952041@nixpkgs.nixlore.dev>
In-Reply-To: <558164@nixpkgs.nixlore.dev>
References: <558164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558164#issuecomment-5654952041
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558164 --package nixosTests.prometheus-exporters`
Commit: `f0f382ab5267c8fed73f9e97a23da48c8ef6b5f8`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nixosTests.prometheus-exporters.sabnzbd
- nixosTests.prometheus-exporters.tailscale

  :white_check_mark: 69 tests built:

- nixosTests.prometheus-exporters.apcupsd
- nixosTests.prometheus-exporters.artifactory
- nixosTests.prometheus-exporters.bind
- nixosTests.prometheus-exporters.bird
- nixosTests.prometheus-exporters.bitcoin
- nixosTests.prometheus-exporters.blackbox
- nixosTests.prometheus-exporters.borgmatic
- nixosTests.prometheus-exporters.collectd
- nixosTests.prometheus-exporters.deluge
- nixosTests.prometheus-exporters.dnsmasq
- nixosTests.prometheus-exporters.dnssec
- nixosTests.prometheus-exporters.domain
- nixosTests.prometheus-exporters.dovecot
- nixosTests.prometheus-exporters.ebpf
- nixosTests.prometheus-exporters.elasticsearch
- nixosTests.prometheus-exporters.exportarr-sonarr
- nixosTests.prometheus-exporters.fail2ban
- nixosTests.prometheus-exporters.fastly
- nixosTests.prometheus-exporters.fritzbox
- nixosTests.prometheus-exporters.graphite
- nixosTests.prometheus-exporters.idrac
- nixosTests.prometheus-exporters.influxdb
- nixosTests.prometheus-exporters.ipmi
- nixosTests.prometheus-exporters.jitsi
- nixosTests.prometheus-exporters.json
- nixosTests.prometheus-exporters.kafka
- nixosTests.prometheus-exporters.keylight
- nixosTests.prometheus-exporters.knot
- nixosTests.prometheus-exporters.kvrocks
- nixosTests.prometheus-exporters.lnd
- nixosTests.prometheus-exporters.mail
- nixosTests.prometheus-exporters.mikrotik
- nixosTests.prometheus-exporters.modemmanager
- nixosTests.prometheus-exporters.mqtt
- nixosTests.prometheus-exporters.mysqld
- nixosTests.prometheus-exporters.nextcloud
- nixosTests.prometheus-exporters.nginx
- nixosTests.prometheus-exporters.nginxlog
- nixosTests.prometheus-exporters.node
- nixosTests.prometheus-exporters.node-cert
- nixosTests.prometheus-exporters.pgbouncer
- nixosTests.prometheus-exporters.php-fpm
- nixosTests.prometheus-exporters.ping
- nixosTests.prometheus-exporters.postfix
- nixosTests.prometheus-exporters.postgres
- nixosTests.prometheus-exporters.process
- nixosTests.prometheus-exporters.pve
- nixosTests.prometheus-exporters.py-air-control
- nixosTests.prometheus-exporters.redis
- nixosTests.prometheus-exporters.restic
- nixosTests.prometheus-exporters.rtl_433
- nixosTests.prometheus-exporters.script
- nixosTests.prometheus-exporters.shelly
- nixosTests.prometheus-exporters.smartctl
- nixosTests.prometheus-exporters.smokeping
- nixosTests.prometheus-exporters.snmp
- nixosTests.prometheus-exporters.snowflake
- nixosTests.prometheus-exporters.sql
- nixosTests.prometheus-exporters.statsd
- nixosTests.prometheus-exporters.storagebox
- nixosTests.prometheus-exporters.surfboard
- nixosTests.prometheus-exporters.systemd
- nixosTests.prometheus-exporters.unbound
- nixosTests.prometheus-exporters.unpoller
- nixosTests.prometheus-exporters.v2ray
- nixosTests.prometheus-exporters.varnish
- nixosTests.prometheus-exporters.wireguard
- nixosTests.prometheus-exporters.yace
- nixosTests.prometheus-exporters.zfs

---

nixosTests.prometheus-exporters.sabnzbd
<pre>machine # [6838428.580185] machine systemd[1]: sabnzbd-apikey.service: Failed with result &#x27;exit-code&#x27;.
machine # [6838431.328849] machine systemd[1]: Started prometheus-sabnzbd-exporter.service.
machine # [6838431.786805] machine prometheus-sabnzbd-exporter-start[3065]: 2026/09/13 17:33:01 ERROR Either SABNZBD_APIKEY or SABNZBD_APIKEY environment variable is required
machine # [6838431.846141] machine systemd[1]: prometheus-sabnzbd-exporter.service: Main process exited, code=exited, status=1/FAILURE
machine # [6838431.846374] machine systemd[1]: prometheus-sabnzbd-exporter.service: Failed with result &#x27;exit-code&#x27;.
machine # [6838431.846794] machine systemd[1]: prometheus-sabnzbd-exporter.service: Consumed 3.284s CPU time over 3.498s wall clock time.
machine # [6838432.023906] machine systemd[1]: prometheus-sabnzbd-exporter.service: Scheduled restart job, restart counter is at 259.
machine # [6838432.026067] machine systemd[1]: Started sabnzbd-apikey.service.
machine # [6838432.027910] machine systemd[1]: Starting prometheus-sabnzbd-exporter.service...
machine # [6838432.077734] machine systemd[1]: sabnzbd-apikey.service: Main process exited, code=exited, status=1/FAILURE
machine # [6838432.077948] machine systemd[1]: sabnzbd-apikey.service: Failed with result &#x27;exit-code&#x27;.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.wait_for_open_port(9387)
!!!
!!! RequestedAssertionFailed: action timed out after 900.83 seconds (timeout=900.0)
cleanup
kill NspawnMachine (pid 50)
Container machine terminated by signal KILL.
(finished: cleanup, in 0.11 seconds)</pre>
