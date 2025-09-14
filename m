From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.1.20 -> 0.1.21
Date: Sun, 14 Sep 2025 08:03:01 +0000
Message-ID: <437409.c3289326258@nixpkgs.nixlore.dev>
In-Reply-To: <437409@nixpkgs.nixlore.dev>
References: <437409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437409#issuecomment-3289326258
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437409 --package gixy.tests`
Commit: `fd2b94e52cc96be7ed47163bece3170b66799141`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- gixy.tests.nginx-http3.angieQuic
- gixy.tests.nginx-http3.nginxQuic

  :white_check_mark: 19 packages built:

- gixy.tests.acme-integration
- gixy.tests.nginx
- gixy.tests.nginx-auth
- gixy.tests.nginx-etag
- gixy.tests.nginx-etag-compression
- gixy.tests.nginx-globalredirect
- gixy.tests.nginx-proxyprotocol
- gixy.tests.nginx-pubhtml
- gixy.tests.nginx-sso
- gixy.tests.nginx-status-page
- gixy.tests.nginx-unix-socket
- gixy.tests.variants.angie
- gixy.tests.variants.angieQuic
- gixy.tests.variants.nginxMainline
- gixy.tests.variants.nginxQuic
- gixy.tests.variants.nginxShibboleth
- gixy.tests.variants.nginxStable
- gixy.tests.variants.openresty
- gixy.tests.variants.tengine

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- gixy.tests.nginx-etag
- gixy.tests.nginx-http3.angieQuic
- gixy.tests.nginx-http3.nginxQuic

  :white_check_mark: 18 packages built:

- gixy.tests.acme-integration
- gixy.tests.nginx
- gixy.tests.nginx-auth
- gixy.tests.nginx-etag-compression
- gixy.tests.nginx-globalredirect
- gixy.tests.nginx-proxyprotocol
- gixy.tests.nginx-pubhtml
- gixy.tests.nginx-sso
- gixy.tests.nginx-status-page
- gixy.tests.nginx-unix-socket
- gixy.tests.variants.angie
- gixy.tests.variants.angieQuic
- gixy.tests.variants.nginxMainline
- gixy.tests.variants.nginxQuic
- gixy.tests.variants.nginxShibboleth
- gixy.tests.variants.nginxStable
- gixy.tests.variants.openresty
- gixy.tests.variants.tengine

---

Error logs: `x86_64-linux`

gixy.tests.nginx-http3.angieQuic
<pre>client # [   12.122390] systemd[1]: Reached target Multi-User System.
client # [   12.123239] systemd[1]: Startup finished in 2.214s (kernel) + 9.907s (userspace) = 12.122s.
server # [   12.357386] dhcpcd[773]: eth0: leased 10.0.2.15 for 86400 seconds
server # [   12.358337] dhcpcd[773]: eth0: adding route to 10.0.2.0/24
server # [   12.359127] dhcpcd[773]: eth0: adding default route via 10.0.2.2
server # [   12.443068] systemd[1]: Started DHCP Client.
server # [   12.445664] systemd[1]: Reached target Multi-User System.
server # [   12.448309] systemd[1]: Startup finished in 2.229s (kernel) + 10.216s (userspace) = 12.446s.
!!! Traceback (most recent call last):
!!!   File "<string>", line 5, in <module>
!!!     client.wait_for_unit("network-online.target")
!!!
!!! RequestedAssertionFailed: unit "network-online.target" is inactive and there are no pending jobs
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill machine (pid 33)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.02 seconds)</pre>

gixy.tests.nginx-http3.nginxQuic
<pre>server # [    8.171357] dhcpcd[775]: eth0: adding route to fec0::/64
server # [    8.172030] dhcpcd[775]: eth0: adding default route via fe80::2
client # [   12.474592] dhcpcd[758]: eth0: leased 10.0.2.15 for 86400 seconds
client # [   12.475478] dhcpcd[758]: eth0: adding route to 10.0.2.0/24
client # [   12.476262] dhcpcd[758]: eth0: adding default route via 10.0.2.2
client # [   12.534179] systemd[1]: Started DHCP Client.
client # [   12.535948] systemd[1]: Reached target Multi-User System.
client # [   12.536875] systemd[1]: Startup finished in 2.163s (kernel) + 10.373s (userspace) = 12.536s.
!!! Traceback (most recent call last):
!!!   File "<string>", line 5, in <module>
!!!     client.wait_for_unit("network-online.target")
!!!
!!! RequestedAssertionFailed: unit "network-online.target" is inactive and there are no pending jobs
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill machine (pid 33)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.02 seconds)</pre>

---

Error logs: `aarch64-linux`

gixy.tests.nginx-etag
<pre>client #   File "/nix/store/qfix4mhw7xp51bhk91kqs4qqz1yvi0c6-python3-3.13.7-env/lib/python3.13/site-packages/selenium/webdriver/common/selenium_managery
client #     raise WebDriverException(f"Unsupported platform/architecture combination: {sys.platform}/{arch}")
client # selenium.common.exceptions.WebDriverException: Message: Unsupported platform/architecture combination: linux/aarch64
client #
client #
client # The above exception was the direct cause of the following exception:
client #
client # Traceback (most recent call last):
client #   File "/run/current-system/sw/bin/test-runner", line 10, in <module>
client #     driver = Firefox(options=options)
client #   File "/nix/store/qfix4mhw7xp51bhk91kqs4qqz1yvi0c6-python3-3.13.7-env/lib/python3.13/site-packages/selenium/webdriver/firefox/webdriver.py", line _
client #     if finder.get_browser_path():
client #        ~~~~~~~~~~~~~~~~~~~~~~~^^
client #   File "/nix/store/qfix4mhw7xp51bhk91kqs4qqz1yvi0c6-python3-3.13.7-env/lib/python3.13/site-packages/selenium/webdriver/common/driver_finder.py", lih
client #     return self._binary_paths()["browser_path"]
client #            ~~~~~~~~~~~~~~~~~~^^
client #   File "/nix/store/qfix4mhw7xp51bhk91kqs4qqz1yvi0c6-python3-3.13.7-env/lib/python3.13/site-packages/selenium/webdriver/common/driver_finder.py", lis
client #     raise NoSuchDriverException(msg) from err
client # selenium.common.exceptions.NoSuchDriverException: Message: Unable to obtain driver for firefox; For documentation on this error, please visit: httpn
client # </pre>

gixy.tests.nginx-http3.angieQuic
<pre>server # [    9.469295] dhcpcd[740]: eth0: adding route to fec0::/64
server # [    9.470446] dhcpcd[740]: eth0: adding default route via fe80::2
client # [   12.449014] dhcpcd[734]: eth0: leased 10.0.2.15 for 86400 seconds
client # [   12.451725] dhcpcd[734]: eth0: adding route to 10.0.2.0/24
client # [   12.453542] dhcpcd[734]: eth0: adding default route via 10.0.2.2
client # [   12.623335] systemd[1]: Started DHCP Client.
client # [   12.625022] systemd[1]: Reached target Multi-User System.
client # [   12.625594] systemd[1]: Startup finished in 2.258s (kernel) + 10.366s (userspace) = 12.624s.
!!! Traceback (most recent call last):
!!!   File "<string>", line 5, in <module>
!!!     client.wait_for_unit("network-online.target")
!!!
!!! RequestedAssertionFailed: unit "network-online.target" is inactive and there are no pending jobs
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13)
kill machine (pid 31)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.02 seconds)</pre>

gixy.tests.nginx-http3.nginxQuic
<pre>client # [   13.901915] systemd[1]: Reached target Multi-User System.
client # [   13.903163] systemd[1]: Startup finished in 2.261s (kernel) + 11.640s (userspace) = 13.902s.
server # [   13.825224] dhcpcd[742]: eth0: leased 10.0.2.15 for 86400 seconds
server # [   13.826610] dhcpcd[742]: eth0: adding route to 10.0.2.0/24
server # [   13.827766] dhcpcd[742]: eth0: adding default route via 10.0.2.2
server # [   13.988771] systemd[1]: Started DHCP Client.
server # [   13.991437] systemd[1]: Reached target Multi-User System.
server # [   13.992574] systemd[1]: Startup finished in 2.358s (kernel) + 11.633s (userspace) = 13.992s.
!!! Traceback (most recent call last):
!!!   File "<string>", line 5, in <module>
!!!     client.wait_for_unit("network-online.target")
!!!
!!! RequestedAssertionFailed: unit "network-online.target" is inactive and there are no pending jobs
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13)
kill machine (pid 30)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.02 seconds)</pre>
