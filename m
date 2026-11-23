From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/phpfpm: more aggressive hardening
Date: Mon, 23 Nov 2026 02:55:14 +0000
Message-ID: <591856.c7090317290@nixpkgs.nixlore.dev>
In-Reply-To: <591856@nixpkgs.nixlore.dev>
References: <591856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856#issuecomment-7090317290
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591856 --additional-package tt-rss.tests --additional-package wordpress.tests --additional-package engelsystem.tests --additional-package kanboard.tests --additional-package pixelfed.tests --additional-package invoiceplane.tests --additional-package firefly-iii.tests --additional-package rss-bridge.tests --additional-package roundcube.tests --additional-package davis.tests --additional-package jirafeau.tests --additional-package flarum.tests --additional-package matomo.tests --additional-package part-db.tests --additional-package freescout.tests --additional-package dolibarr.tests --additional-package grocy.tests --additional-package selfoss.tests --additional-package strichliste.tests --additional-package dokuwiki.tests --additional-package php.tests.nixos --additional-package movim.tests --additional-package nextcloud.tests --additional-package limesurvey.tests --additional-package icingaweb2.tests --additional-package mediawiki.tests --additional-package monica.tests --additional-package loops-server.tests --additional-package pelican-panel.tests --additional-package kimai.tests --additional-package moodle.tests --additional-package speedtest-tracker.tests --additional-package librenms.tests --additional-package cloudlog.tests --additional-package nixosTests.prometheus-exporters.php-fpm --additional-package privatebin.tests --additional-package bookstack.tests`
Commit: `0c0b4858e136ca6292e1c5ad2ae650abbfe244cd`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- flarum.tests
- nextcloud.tests

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 39 packages failed to build:

- bookstack.tests
- cloudlog.tests.cloudlog
- davis.tests.davis
- dokuwiki.tests.dokuwiki
- dolibarr.tests.dolibarr
- engelsystem.tests
- firefly-iii.tests
- freescout.tests.integration
- freescout.tests.upgrade
- grocy.tests.grocy
- icingaweb2.tests.icingaweb2
- invoiceplane.tests.invoiceplane
- jirafeau.tests.jirafeau
- kanboard.tests.kanboard
- kimai.tests.kimai
- librenms.tests.librenms
- limesurvey.tests.limesurvey
- loops-server.tests.loops-server
- matomo.tests.matomo
- mediawiki.tests.mysql
- mediawiki.tests.postgresql
- monica.tests.monica
- moodle.tests.moodle
- movim.tests.movim.ejabberd-h2o
- movim.tests.movim.prosody-nginx
- nixosTests.prometheus-exporters.php-fpm
- part-db.tests.part-db
- pelican-panel.tests.pelican-panel
- php.tests.nixos.fpm
- pixelfed.tests.standard
- privatebin.tests
- roundcube.tests.roundcube
- rss-bridge.tests.caddy
- rss-bridge.tests.nginx
- selfoss.tests.nixos
- speedtest-tracker.tests
- strichliste.tests.strichliste
- tt-rss.tests.tt-rss
- wordpress.tests.wordpress

  :white_check_mark: 3 packages built:

- php.tests.nixos.fpm-modular
- php.tests.nixos.httpd
- php.tests.nixos.pcre

---

Error logs: `x86_64-linux`

bookstack.tests
<pre>    ^
  File &quot;/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 495, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 994, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1283, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1444, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>

grocy.tests.grocy
<pre>       ~~^^^^^^^
  File &quot;/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 884, in port_is_open
    status, _ = self.execute(f&quot;nc -z {addr} {port}&quot;)
                ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 994, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1283, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1444, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>

invoiceplane.tests.invoiceplane
<pre>invoiceplane_nginx # [  106.713499] mysql-pre-start[723]: Couldn&#x27;t set an owner to &#x27;/nix/store/2gk67lbk90swl9a65cczxx7r6541aa09-mariadb-server-11.4.13/lib/mysql/plugin/auth_pam_tool_dir/auth_pam_tool&#x27;.
invoiceplane_nginx # [  106.755338] mysql-pre-start[723]: It must be root, the PAM authentication plugin doesn&#x27;t work otherwise..
invoiceplane_nginx # [  106.787773] mysql-pre-start[765]: chown: changing ownership of &#x27;/nix/store/2gk67lbk90swl9a65cczxx7r6541aa09-mariadb-server-11.4.13/lib/mysql/plugin/auth_pam_tool_dir&#x27;: Read-only file system
invoiceplane_nginx # [  106.818581] mysql-pre-start[723]: Cannot change ownership of the &#x27;/nix/store/2gk67lbk90swl9a65cczxx7r6541aa09-mariadb-server-11.4.13/lib/mysql/plugin/auth_pam_tool_dir&#x27; directory
invoiceplane_nginx # [  106.857409] mysql-pre-start[723]: to the &#x27;mysql&#x27; user. Check that you have the necessary permissions and try again.
invoiceplane_nginx # [  106.884333] mysql-pre-start[723]: Installing MariaDB/MySQL system tables in &#x27;/var/lib/mysql&#x27; ...
invoiceplane_caddy # [  106.602566] Console: switching to colour frame buffer device 160x50
invoiceplane_caddy # [  106.651495] bochs-drm 0000:00:01.0: [drm] fb0: bochs-drmdrmfb frame buffer device
invoiceplane_caddy # [  106.743967] kvm_amd: TSC scaling supported
invoiceplane_caddy # [  106.755527] kvm_amd: Nested Virtualization enabled
invoiceplane_caddy # [  106.770533] kvm_amd: Nested Paging enabled
invoiceplane_caddy # [  106.791519] kvm_amd: LBR virtualization supported
invoiceplane_caddy # [  106.820524] kvm_amd: Virtual VMLOAD VMSAVE supported
invoiceplane_caddy # [  106.839669] kvm_amd: Virtual GIF supported
invoiceplane_nginx # [  108.028824] kvm_amd: TSC scaling supported
invoiceplane_nginx # [  108.028856] kvm_amd: Nested Virtualization enabled
invoiceplane_nginx # [  108.028859] kvm_amd: Nested Paging enabled
invoiceplane_nginx # [  108.028876] kvm_amd: LBR virtualization supported
invoiceplane_nginx # [  108.028881] kvm_amd: Virtual VMLOAD VMSAVE supported
invoiceplane_nginx # [  108.028882] kvm_amd: Virtual GIF supported</pre>
