From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: move prometheus packages to pkgs/by-name
Date: Wed, 18 Feb 2026 23:23:26 +0000
Message-ID: <491874.c3923736490@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874#issuecomment-3923736490
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No new failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491874 --package nixosTests.prometheus --package nixosTests.prometheus-exporters`
Commit: `4e4f1f2b7258db381894f245a20ca4ff3467f319`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- nixosTests.prometheus-exporters.modemmanager
- nixosTests.prometheus-exporters.sabnzbd
- nixosTests.prometheus-exporters.storagebox
- nixosTests.prometheus-exporters.varnish

  :white_check_mark: 71 tests built:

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
- nixosTests.prometheus-exporters.exportarr-sonarr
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
- nixosTests.prometheus-exporters.lnd
- nixosTests.prometheus-exporters.mail
- nixosTests.prometheus-exporters.mikrotik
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
- nixosTests.prometheus-exporters.rspamd
- nixosTests.prometheus-exporters.rtl_433
- nixosTests.prometheus-exporters.script
- nixosTests.prometheus-exporters.shelly
- nixosTests.prometheus-exporters.smartctl
- nixosTests.prometheus-exporters.smokeping
- nixosTests.prometheus-exporters.snmp
- nixosTests.prometheus-exporters.sql
- nixosTests.prometheus-exporters.statsd
- nixosTests.prometheus-exporters.surfboard
- nixosTests.prometheus-exporters.systemd
- nixosTests.prometheus-exporters.tailscale
- nixosTests.prometheus-exporters.unbound
- nixosTests.prometheus-exporters.unpoller
- nixosTests.prometheus-exporters.v2ray
- nixosTests.prometheus-exporters.wireguard
- nixosTests.prometheus-exporters.zfs
- nixosTests.prometheus.alertmanager
- nixosTests.prometheus.alertmanager-ntfy
- nixosTests.prometheus.config-reload
- nixosTests.prometheus.federation
- nixosTests.prometheus.prometheus-pair
- nixosTests.prometheus.pushgateway
- nixosTests.prometheus.remote-write
- nixosTests.prometheus.ui

---

Error logs: `x86_64-linux`

nixosTests.prometheus-exporters.modemmanager
<pre>modemmanager # [   11.805393] systemd[1]: prometheus-modemmanager-exporter.service: Start request repeated too quickly.
modemmanager # [   11.807695] systemd[1]: prometheus-modemmanager-exporter.service: Failed with result &#x27;exit-code&#x27;.
modemmanager # [   11.811122] systemd[1]: Failed to start prometheus-modemmanager-exporter.service.
modemmanager # [   12.660554] ModemManager[711]: &lt;msg&gt; [base-manager] couldn&#x27;t check support for device &#x27;/sys/devices/pci0000:00/0000:00:03.0&#x27;: not supported by any plugin
modemmanager # [   12.663802] ModemManager[711]: &lt;msg&gt; [base-manager] couldn&#x27;t check support for device &#x27;/sys/devices/pci0000:00/0000:00:09.0&#x27;: not supported by any plugin
modemmanager # [   20.358181] systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
modemmanager # [   38.700365] systemd[1]: systemd-hostnamed.service: Deactivated successfully.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
!!!     modemmanager.wait_for_open_port(9539)
!!!
!!! RequestedAssertionFailed: action timed out after 900.94 seconds (timeout=900)
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>

nixosTests.prometheus-exporters.sabnzbd
<pre>sabnzbd # [   12.990607] systemd[1]: prometheus-sabnzbd-exporter.service: Failed with result &#x27;exit-code&#x27;.
sabnzbd # [   13.339210] systemd[1]: prometheus-sabnzbd-exporter.service: Scheduled restart job, restart counter is at 5.
sabnzbd # [   13.341188] systemd[1]: sabnzbd-apikey.service: Start request repeated too quickly.
sabnzbd # [   13.344055] systemd[1]: sabnzbd-apikey.service: Failed with result &#x27;exit-code&#x27;.
sabnzbd # [   13.345892] systemd[1]: Failed to start sabnzbd-apikey.service.
sabnzbd # [   13.347329] systemd[1]: Dependency failed for prometheus-sabnzbd-exporter.service.
sabnzbd # [   13.349109] systemd[1]: prometheus-sabnzbd-exporter.service: Job prometheus-sabnzbd-exporter.service/start failed with result &#x27;dependency&#x27;.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     sabnzbd.wait_for_open_port(9387)
!!!
!!! RequestedAssertionFailed: action timed out after 900.03 seconds (timeout=900)
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)</pre>

nixosTests.prometheus-exporters.storagebox
<pre>storagebox # [  899.449944] prometheus-storagebox-exporter-start[5147]: 2026/02/18 23:22:38 error retrieving server: Get &quot;https://api.hetzner.com/v1/storage_boxes?page=1&amp;per_page=50&quot;: dial tcp: lookup api.hetzner.com: Temporary failure in name resolution
storagebox # [  899.454703] systemd[1]: prometheus-storagebox-exporter.service: Main process exited, code=exited, status=1/FAILURE
storagebox # [  899.456824] systemd[1]: prometheus-storagebox-exporter.service: Failed with result &#x27;exit-code&#x27;.
storagebox # [  899.459505] systemd[1]: prometheus-storagebox-exporter.service: Consumed 28ms CPU time, 2.2M memory peak, 288B outgoing IP traffic.
storagebox # [  900.095538] systemd[1]: Starting Cleanup of Temporary Directories...
storagebox # [  900.169043] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
storagebox # [  900.171200] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     storagebox.wait_for_unit(&quot;prometheus-storagebox-exporter.service&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900.19 seconds (timeout=900)
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>

nixosTests.prometheus-exporters.varnish
<pre>varnish: (finished: waiting for TCP port 6081 on localhost, in 3.35 seconds)
varnish: waiting for TCP port 9131 on localhost
varnish # Connection to localhost (::1) 9131 port [tcp/dddp] succeeded!
varnish: (finished: waiting for TCP port 9131 on localhost, in 0.03 seconds)
varnish: must succeed: curl -sSf http://localhost:9131/metrics | grep &#x27;varnish_up 1&#x27;
varnish # [   11.909043] prometheus_varnish_exporter[792]: 2026/02/18 23:07:52 [ERROR] varnishstat scrape failed: exit status 1
varnish: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     varnish.succeed(&quot;curl -sSf http://localhost:9131/metrics | grep &#x27;varnish_up 1&#x27;&quot;)
!!!
!!! RequestedAssertionFailed: command `curl -sSf http://localhost:9131/metrics | grep &#x27;varnish_up 1&#x27;` failed (exit code 1)
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.13 seconds)</pre>
