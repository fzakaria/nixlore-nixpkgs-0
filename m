From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] nginx: 1.28.2 -> 1.28.3, nginxMainline: 1.29.5 -> 1.29.7
Date: Sat, 28 Mar 2026 21:55:45 +0000
Message-ID: <504168.r4026075578@nixpkgs.nixlore.dev>
In-Reply-To: <504168@nixpkgs.nixlore.dev>
References: <504168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504168#pullrequestreview-4026075578
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 test failure is unrelated to this change

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504168 --additional-package nginx.tests`
Commit: `0a2c623cf11b4d9a0e071b7e0f63cca1d0b6ecba`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nginx.tests.nginx-etag

  :white_check_mark: 32 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginx.tests.acme-integration
- nginx.tests.acme-integration-without-reload
- nginx.tests.nginx
- nginx.tests.nginx-auth
- nginx.tests.nginx-etag-compression
- nginx.tests.nginx-globalredirect
- nginx.tests.nginx-http3.angie
- nginx.tests.nginx-http3.nginx
- nginx.tests.nginx-proxyprotocol
- nginx.tests.nginx-pubhtml
- nginx.tests.nginx-sso
- nginx.tests.nginx-status-page
- nginx.tests.nginx-unix-socket
- nginx.tests.variants.angie
- nginx.tests.variants.nginxMainline
- nginx.tests.variants.nginxShibboleth
- nginx.tests.variants.nginxStable
- nginx.tests.variants.openresty
- nginx.tests.variants.tengine
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- tests.testers.lycheeLinkCheck.network

---

Error logs: `aarch64-linux`

nginx.tests.nginx-etag
<pre>client # selenium.common.exceptions.NoSuchDriverException: Message: Unable to obtain driver for firefox; For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors/driver_location
client #
server # [  908.778891] systemd[1]: Starting Cleanup of Temporary Directories...
server # [  908.866403] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
server # [  908.869164] systemd[1]: Finished Cleanup of Temporary Directories.
client # [  919.091360] systemd[1]: Starting Cleanup of Temporary Directories...
client # [  919.251183] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
client # [  919.255160] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 6, in &lt;module&gt;
!!!     client.wait_for_file(&quot;/tmp/passed_stage1&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 11)
qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/w9vd2kfzfkz90g7005hbqp01cz6pgg25-python3-3.13.12/bin/python3.13)
kill machine (pid 33)
qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/w9vd2kfzfkz90g7005hbqp01cz6pgg25-python3-3.13.12/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.06 seconds)</pre>
