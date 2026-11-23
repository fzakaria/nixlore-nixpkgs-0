From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/phpfpm: more aggressive hardening
Date: Mon, 23 Nov 2026 04:02:02 +0000
Message-ID: <591856.c7091218414@nixpkgs.nixlore.dev>
In-Reply-To: <591856@nixpkgs.nixlore.dev>
References: <591856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856#issuecomment-7091218414
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591856 --additional-package selfoss.tests --additional-package monica.tests --additional-package freescout.tests --additional-package privatebin.tests --additional-package grocy.tests --additional-package strichliste.tests --additional-package tt-rss.tests --additional-package matomo.tests --additional-package pelican-panel.tests --additional-package davis.tests --additional-package wordpress.tests --additional-package pixelfed.tests --additional-package php.tests.nixos --additional-package bookstack.tests --additional-package firefly-iii.tests --additional-package mediawiki.tests --additional-package invoiceplane.tests --additional-package loops-server.tests --additional-package part-db.tests --additional-package jirafeau.tests --additional-package moodle.tests --additional-package limesurvey.tests --additional-package rss-bridge.tests --additional-package librenms.tests --additional-package kanboard.tests --additional-package flarum.tests --additional-package roundcube.tests --additional-package movim.tests --additional-package engelsystem.tests --additional-package nextcloud.tests --additional-package dolibarr.tests --additional-package nixosTests.prometheus-exporters.php-fpm --additional-package icingaweb2.tests --additional-package dokuwiki.tests --additional-package kimai.tests --additional-package cloudlog.tests --additional-package speedtest-tracker.tests`
Commit: `0c0b4858e136ca6292e1c5ad2ae650abbfe244cd`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- flarum.tests
- nextcloud.tests

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 4 packages failed to build:

- limesurvey.tests.limesurvey
- moodle.tests.moodle
- part-db.tests.part-db
- strichliste.tests.strichliste

  ✅ 38 tests built:

- bookstack.tests
- engelsystem.tests
- cloudlog.tests.cloudlog
- davis.tests.davis
- dokuwiki.tests.dokuwiki
- freescout.tests.integration
- firefly-iii.tests
- dolibarr.tests.dolibarr
- grocy.tests.grocy
- freescout.tests.upgrade
- icingaweb2.tests.icingaweb2
- jirafeau.tests.jirafeau
- invoiceplane.tests.invoiceplane
- kanboard.tests.kanboard
- kimai.tests.kimai
- matomo.tests.matomo
- mediawiki.tests.mysql
- librenms.tests.librenms
- mediawiki.tests.postgresql
- monica.tests.monica
- movim.tests.movim.prosody-nginx
- movim.tests.movim.ejabberd-h2o
- nixosTests.prometheus-exporters.php-fpm
- loops-server.tests.loops-server
- php.tests.nixos.httpd
- php.tests.nixos.fpm-modular
- php.tests.nixos.pcre
- privatebin.tests
- pixelfed.tests.standard
- pelican-panel.tests.pelican-panel
- php.tests.nixos.fpm
- roundcube.tests.roundcube
- selfoss.tests.nixos
- speedtest-tracker.tests
- tt-rss.tests.tt-rss
- rss-bridge.tests.caddy
- rss-bridge.tests.nginx
- wordpress.tests.wordpress

---

Error logs: `x86_64-linux`

limesurvey.tests.limesurvey
<pre>machine # [   12.289931] xy3147zginvlfnqaplnnkcsg45qbh9h9-limesurvey-phpfpm-exec-pre[1051]: chown: cannot access &#x27;/var/lib/limesurvey/credentials/encryption_nonce&#x27;: Permission denied
machine # [   12.292046] systemd[1]: phpfpm-limesurvey.service: Control process exited, code=exited, status=1/FAILURE
machine # [   12.292829] systemd[1]: phpfpm-limesurvey.service: Failed with result &#x27;exit-code&#x27;.
machine # [   12.294148] systemd[1]: Failed to start PHP FastCGI Process Manager service for pool limesurvey.
machine # [   12.478298] systemd[1]: phpfpm-limesurvey.service: Scheduled restart job, restart counter is at 5.
machine # [   12.479647] systemd[1]: phpfpm-limesurvey.service: Start request repeated too quickly.
machine # [   12.481248] systemd[1]: phpfpm-limesurvey.service: Failed with result &#x27;start-limit-hit&#x27;.
machine # [   12.482619] systemd[1]: Failed to start PHP FastCGI Process Manager service for pool limesurvey.
[13.83s] !!! Traceback (most recent call last):
[13.84s] !!!   File &quot;&lt;string&gt;&quot;, line 6, in &lt;module&gt;
[13.84s] !!!     machine.wait_for_unit(&quot;phpfpm-limesurvey.service&quot;)
[13.84s] !!!
[13.84s] !!! RequestedAssertionFailed: unit &quot;phpfpm-limesurvey.service&quot; reached state &quot;failed&quot;
[13.84s] cleanup
[13.84s] kill QemuMachine (pid 48)
machine # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
machine # [2026-11-23T03:43:18Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T03:43:18Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T03:43:18Z INFO  virtiofsd] Client disconnected, shutting down
[13.94s] (finished: cleanup, in 0.10 seconds)</pre>

moodle.tests.moodle
<pre>machine #                                  Dload  Upload  Total   Spent   Left   Speed
machine #   0      0   0      0   0      0      0      0                              0100   1301   0   1301   0      0 194.7k      0                              0100   1301   0   1301   0      0 162.3k      0                              0100   1301   0   1301   0      0 139.4k      0                              0
machine # [  966.121920] php[6840]: Ran 0 adhoc tasks found at Mon, 23 Nov 2026 04:01:55 +0000
machine # [  966.123957] php[6840]: Cron run completed correctly
machine # [  966.124671] php[6840]: Cron completed at 04:01:55 in 0.010765 seconds. Memory used: 17.6 MB. Continuing to check for tasks for 179 more seconds.
machine #   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
machine #                                  Dload  Upload  Total   Spent   Left   Speed
machine #   0      0   0      0   0      0      0      0                              0100   1301   0   1301   0      0 216.9k      0                              0100   1301   0   1301   0      0 177.9k      0                              0100   1301   0   1301   0      0 151.6k      0                              0
[967.04s] !!! Traceback (most recent call last):
[967.16s] !!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
[967.16s] !!!     machine.wait_until_succeeds(&quot;curl http://localhost/ | grep &#x27;You are not logged in&#x27;&quot;)
[967.16s] !!!
[967.16s] !!! RequestedAssertionFailed: action timed out after 900.54 seconds (timeout=900.0)
[967.16s] cleanup
[967.16s] kill QemuMachine (pid 48)
machine # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
machine # [2026-11-23T04:01:56Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T04:01:56Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T04:01:56Z INFO  virtiofsd] Client disconnected, shutting down
[967.26s] (finished: cleanup, in 0.11 seconds)</pre>

part-db.tests.part-db
<pre>machine # [   12.847998] php-fpm[926]: [NOTICE] Terminating ...
machine # [   12.850098] php-fpm[926]: [NOTICE] exiting, bye-bye!
machine # [   12.856166] systemd[1]: phpfpm-part-db.service: Failed with result &#x27;exit-code&#x27;.
machine # [   12.857417] systemd[1]: Failed to start PHP FastCGI Process Manager service for pool part-db.
machine # [   13.000651] systemd[1]: phpfpm-part-db.service: Scheduled restart job, restart counter is at 5.
machine # [   13.004434] systemd[1]: phpfpm-part-db.service: Start request repeated too quickly.
machine # [   13.006316] systemd[1]: phpfpm-part-db.service: Failed with result &#x27;start-limit-hit&#x27;.
machine # [   13.007035] systemd[1]: Failed to start PHP FastCGI Process Manager service for pool part-db.
[14.81s] !!! Traceback (most recent call last):
[14.81s] !!!   File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
[14.81s] !!!     machine.wait_for_unit(&quot;phpfpm-part-db.service&quot;)
[14.81s] !!!
[14.81s] !!! RequestedAssertionFailed: unit &quot;phpfpm-part-db.service&quot; reached state &quot;failed&quot;
[14.81s] cleanup
[14.81s] kill QemuMachine (pid 48)
machine # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
machine # [2026-11-23T03:43:19Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T03:43:19Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T03:43:19Z INFO  virtiofsd] Client disconnected, shutting down
[14.93s] (finished: cleanup, in 0.12 seconds)</pre>

strichliste.tests.strichliste
<pre>server # [268156.527967] server phpfpm-strichliste-pre-start[383]: In Kernel.php line 618:
server # [268156.527967] server phpfpm-strichliste-pre-start[383]:
server # [268156.527967] server phpfpm-strichliste-pre-start[383]:   Unable to create the &quot;cache&quot; directory (/var/cache/strichliste/prod).
server # [268156.527967] server phpfpm-strichliste-pre-start[383]:
server # [268156.532148] server systemd[1]: phpfpm-strichliste.service: Control process exited, code=exited, status=1/FAILURE
server # [268156.532181] server systemd[1]: phpfpm-strichliste.service: Failed to read pids.max for control group /system.slice/system-phpfpm.slice/phpfpm-strichliste.service, ignoring: No data available
server # [268156.532198] server systemd[1]: phpfpm-strichliste.service: Failed to read pids.max for control group /system.slice/system-phpfpm.slice/phpfpm-strichliste.service, ignoring: No data available
server # [268156.532209] server systemd[1]: phpfpm-strichliste.service: Failed with result &#x27;exit-code&#x27;.
server # [268156.532311] server systemd[1]: Failed to start PHP FastCGI Process Manager service for pool strichliste.
server # [268156.770249] server systemd[1]: phpfpm-strichliste.service: Scheduled restart job, restart counter is at 4.
server # [268156.772882] server systemd[1]: Starting PHP FastCGI Process Manager service for pool strichliste...
[5.77s] !!! Traceback (most recent call last):
[5.77s] !!!   File &quot;&lt;string&gt;&quot;, line 45, in &lt;module&gt;
[5.77s] !!!     server.wait_for_unit(&quot;phpfpm-strichliste.service&quot;)
[5.77s] !!!
[5.77s] !!! RequestedAssertionFailed: unit &quot;phpfpm-strichliste.service&quot; reached state &quot;failed&quot;
[5.77s] cleanup
[5.77s] kill NspawnMachine (pid 53)
Container server terminated by signal KILL.
[5.84s] (finished: cleanup, in 0.06 seconds)</pre>
