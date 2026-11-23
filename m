From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/phpfpm: more aggressive hardening
Date: Mon, 23 Nov 2026 03:29:38 +0000
Message-ID: <591856.c7090787933@nixpkgs.nixlore.dev>
In-Reply-To: <591856@nixpkgs.nixlore.dev>
References: <591856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856#issuecomment-7090787933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591856 --additional-package flarum.tests --additional-package rss-bridge.tests --additional-package php.tests.nixos --additional-package bookstack.tests --additional-package limesurvey.tests --additional-package jirafeau.tests --additional-package roundcube.tests --additional-package speedtest-tracker.tests --additional-package pixelfed.tests --additional-package dolibarr.tests --additional-package grocy.tests --additional-package dokuwiki.tests --additional-package moodle.tests --additional-package tt-rss.tests --additional-package invoiceplane.tests --additional-package privatebin.tests --additional-package mediawiki.tests --additional-package movim.tests --additional-package davis.tests --additional-package kanboard.tests --additional-package cloudlog.tests --additional-package nixosTests.prometheus-exporters.php-fpm --additional-package icingaweb2.tests --additional-package firefly-iii.tests --additional-package kimai.tests --additional-package strichliste.tests --additional-package engelsystem.tests --additional-package freescout.tests --additional-package pelican-panel.tests --additional-package selfoss.tests --additional-package monica.tests --additional-package librenms.tests --additional-package wordpress.tests --additional-package loops-server.tests --additional-package nextcloud.tests --additional-package matomo.tests --additional-package part-db.tests`
Commit: `0c0b4858e136ca6292e1c5ad2ae650abbfe244cd`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- flarum.tests
- nextcloud.tests

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 5 packages failed to build:

- dolibarr.tests.dolibarr
- limesurvey.tests.limesurvey
- moodle.tests.moodle
- part-db.tests.part-db
- strichliste.tests.strichliste

  ✅ 37 tests built:

- bookstack.tests
- cloudlog.tests.cloudlog
- engelsystem.tests
- davis.tests.davis
- firefly-iii.tests
- dokuwiki.tests.dokuwiki
- grocy.tests.grocy
- icingaweb2.tests.icingaweb2
- freescout.tests.upgrade
- freescout.tests.integration
- kanboard.tests.kanboard
- jirafeau.tests.jirafeau
- invoiceplane.tests.invoiceplane
- kimai.tests.kimai
- matomo.tests.matomo
- loops-server.tests.loops-server
- librenms.tests.librenms
- mediawiki.tests.mysql
- mediawiki.tests.postgresql
- monica.tests.monica
- movim.tests.movim.ejabberd-h2o
- nixosTests.prometheus-exporters.php-fpm
- movim.tests.movim.prosody-nginx
- pelican-panel.tests.pelican-panel
- php.tests.nixos.fpm
- php.tests.nixos.httpd
- php.tests.nixos.fpm-modular
- pixelfed.tests.standard
- privatebin.tests
- roundcube.tests.roundcube
- rss-bridge.tests.caddy
- speedtest-tracker.tests
- php.tests.nixos.pcre
- selfoss.tests.nixos
- tt-rss.tests.tt-rss
- rss-bridge.tests.nginx
- wordpress.tests.wordpress

---

Error logs: `x86_64-linux`

dolibarr.tests.dolibarr
<pre>nginx_mysql #
nginx_mysql # curl: (22) The requested URL returned error: 504
[109.16s] nginx_mysql: output:
[109.21s] !!! Traceback (most recent call last):
[109.22s] !!!   File &quot;&lt;string&gt;&quot;, line 32, in &lt;module&gt;
[109.22s] !!!     machine.succeed(&#x27;curl -fL -X POST http://localhost/install/step2.php --data &quot;testpost=ok&amp;action=set&amp;dolibarr_main_db_character_set=utf8&amp;dolibarr_main_db_collation=utf8_unicode_ci&amp;selectlang=auto&quot;&#x27;)
[109.22s] !!!
[109.22s] !!! RequestedAssertionFailed: command `curl -fL -X POST http://localhost/install/step2.php --data &quot;testpost=ok&amp;action=set&amp;dolibarr_main_db_character_set=utf8&amp;dolibarr_main_db_collation=utf8_unicode_ci&amp;selectlang=auto&quot;` failed (exit code 22)
[109.22s] cleanup
[109.23s] kill QemuMachine (pid 49)
h2o_postgresql # qemu-system-x86_64: terminating on signal 15 from pid 49 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
h2o_postgresql # [2026-11-23T03:11:19Z INFO  virtiofsd] Client disconnected, shutting down
h2o_postgresql # [2026-11-23T03:11:19Z INFO  virtiofsd] Client disconnected, shutting down
h2o_postgresql # [2026-11-23T03:11:19Z INFO  virtiofsd] Client disconnected, shutting down
[110.30s] kill QemuMachine (pid 50)
nginx_mysql # qemu-system-x86_64: terminating on signal 15 from pid 50 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
nginx_mysql # [2026-11-23T03:11:20Z INFO  virtiofsd] Client disconnected, shutting down
nginx_mysql # [2026-11-23T03:11:20Z INFO  virtiofsd] Client disconnected, shutting down
nginx_mysql # [2026-11-23T03:11:20Z INFO  virtiofsd] Client disconnected, shutting down
[111.53s] (finished: cleanup, in 2.31 seconds)</pre>

limesurvey.tests.limesurvey
<pre>machine # [   54.629755] xy3147zginvlfnqaplnnkcsg45qbh9h9-limesurvey-phpfpm-exec-pre[1443]: chown: cannot access &#x27;/var/lib/limesurvey/credentials/encryption_nonce&#x27;: Permission denied
machine # [   54.632936] systemd[1]: phpfpm-limesurvey.service: Control process exited, code=exited, status=1/FAILURE
machine # [   54.633748] systemd[1]: phpfpm-limesurvey.service: Failed with result &#x27;exit-code&#x27;.
machine # [   54.634556] systemd[1]: Failed to start PHP FastCGI Process Manager service for pool limesurvey.
machine # [   54.824938] systemd[1]: phpfpm-limesurvey.service: Scheduled restart job, restart counter is at 5.
machine # [   54.829901] systemd[1]: phpfpm-limesurvey.service: Start request repeated too quickly.
machine # [   54.835209] systemd[1]: phpfpm-limesurvey.service: Failed with result &#x27;start-limit-hit&#x27;.
machine # [   54.837481] systemd[1]: Failed to start PHP FastCGI Process Manager service for pool limesurvey.
[58.76s] !!! Traceback (most recent call last):
[58.81s] !!!   File &quot;&lt;string&gt;&quot;, line 6, in &lt;module&gt;
[58.81s] !!!     machine.wait_for_unit(&quot;phpfpm-limesurvey.service&quot;)
[58.81s] !!!
[58.81s] !!! RequestedAssertionFailed: unit &quot;phpfpm-limesurvey.service&quot; reached state &quot;failed&quot;
[58.85s] cleanup
[58.89s] kill QemuMachine (pid 48)
machine # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
machine # [2026-11-23T03:10:29Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T03:10:29Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T03:10:29Z INFO  virtiofsd] Client disconnected, shutting down
[60.82s] (finished: cleanup, in 1.97 seconds)</pre>

moodle.tests.moodle
<pre>machine #                                  Dload  Upload  Total   Spent   Left   Speed
machine #   0      0   0      0   0      0      0      0                              0100   1301   0   1301   0      0 201.0k      0                              0100   1301   0   1301   0      0 166.4k      0                              0100   1301   0   1301   0      0 142.3k      0                              0
machine # [ 1196.716251] php[7618]: Ran 0 adhoc tasks found at Mon, 23 Nov 2026 03:29:29 +0000
machine # [ 1196.717373] php[7618]: Cron run completed correctly
machine # [ 1196.717960] php[7618]: Cron completed at 03:29:29 in 0.007699 seconds. Memory used: 31.9 MB. Continuing to check for tasks for 1 more seconds.
machine #   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
machine #                                  Dload  Upload  Total   Spent   Left   Speed
machine #   0      0   0      0   0      0      0      0                              0100   1301   0   1301   0      0 207.1k      0                              0100   1301   0   1301   0      0 169.0k      0                              0100   1301   0   1301   0      0 144.1k      0                              0
[1199.97s] !!! Traceback (most recent call last):
[1200.10s] !!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
[1200.10s] !!!     machine.wait_until_succeeds(&quot;curl http://localhost/ | grep &#x27;You are not logged in&#x27;&quot;)
[1200.10s] !!!
[1200.10s] !!! RequestedAssertionFailed: action timed out after 900.80 seconds (timeout=900.0)
[1200.11s] cleanup
[1200.11s] kill QemuMachine (pid 48)
machine # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
machine # [2026-11-23T03:29:30Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T03:29:30Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T03:29:30Z INFO  virtiofsd] Client disconnected, shutting down
[1200.53s] (finished: cleanup, in 0.42 seconds)</pre>

part-db.tests.part-db
<pre>machine # [   37.513757] php-fpm[1109]: [NOTICE] Terminating ...
machine # [   37.519300] php-fpm[1109]: [NOTICE] exiting, bye-bye!
machine # [   37.542780] systemd[1]: phpfpm-part-db.service: Failed with result &#x27;exit-code&#x27;.
machine # [   37.548419] systemd[1]: Failed to start PHP FastCGI Process Manager service for pool part-db.
machine # [   37.893041] systemd[1]: phpfpm-part-db.service: Scheduled restart job, restart counter is at 5.
machine # [   37.894699] systemd[1]: phpfpm-part-db.service: Start request repeated too quickly.
machine # [   37.895921] systemd[1]: phpfpm-part-db.service: Failed with result &#x27;start-limit-hit&#x27;.
machine # [   37.896979] systemd[1]: Failed to start PHP FastCGI Process Manager service for pool part-db.
[42.70s] !!! Traceback (most recent call last):
[42.75s] !!!   File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
[42.75s] !!!     machine.wait_for_unit(&quot;phpfpm-part-db.service&quot;)
[42.75s] !!!
[42.75s] !!! RequestedAssertionFailed: unit &quot;phpfpm-part-db.service&quot; reached state &quot;failed&quot;
[42.78s] cleanup
[42.79s] kill QemuMachine (pid 48)
machine # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
machine # [2026-11-23T03:10:12Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T03:10:12Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-23T03:10:12Z INFO  virtiofsd] Client disconnected, shutting down
[43.76s] (finished: cleanup, in 0.98 seconds)</pre>

strichliste.tests.strichliste
<pre>server # [266284.119722] server phpfpm-strichliste-pre-start[393]:   Unable to create the &quot;cache&quot; directory (/var/cache/strichliste/prod).
server # [266284.119722] server phpfpm-strichliste-pre-start[393]:
server # [266284.125451] server systemd[1]: phpfpm-strichliste.service: Control process exited, code=exited, status=1/FAILURE
server # [266284.125530] server systemd[1]: phpfpm-strichliste.service: Failed to read pids.max for control group /system.slice/system-phpfpm.slice/phpfpm-strichliste.service, ignoring: No data available
server # [266284.125593] server systemd[1]: phpfpm-strichliste.service: Failed to read pids.max for control group /system.slice/system-phpfpm.slice/phpfpm-strichliste.service, ignoring: No data available
server # [266284.125626] server systemd[1]: phpfpm-strichliste.service: Failed with result &#x27;exit-code&#x27;.
server # [266284.125855] server systemd[1]: Failed to start PHP FastCGI Process Manager service for pool strichliste.
server # [266284.316104] server systemd[1]: phpfpm-strichliste.service: Scheduled restart job, restart counter is at 5.
server # [266284.316307] server systemd[1]: phpfpm-strichliste.service: Start request repeated too quickly.
server # [266284.316315] server systemd[1]: phpfpm-strichliste.service: Failed with result &#x27;start-limit-hit&#x27;.
server # [266284.316357] server systemd[1]: Failed to start PHP FastCGI Process Manager service for pool strichliste.
[10.91s] !!! Traceback (most recent call last):
[10.92s] !!!   File &quot;&lt;string&gt;&quot;, line 45, in &lt;module&gt;
[10.92s] !!!     server.wait_for_unit(&quot;phpfpm-strichliste.service&quot;)
[10.92s] !!!
[10.92s] !!! RequestedAssertionFailed: unit &quot;phpfpm-strichliste.service&quot; reached state &quot;failed&quot;
[10.92s] cleanup
[10.92s] kill NspawnMachine (pid 53)
[10.98s] (finished: cleanup, in 0.07 seconds)
Container server terminated by signal KILL.</pre>
