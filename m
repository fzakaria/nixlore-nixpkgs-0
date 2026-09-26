From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.6.21 -> 2.6.23
Date: Sat, 26 Sep 2026 08:50:04 +0000
Message-ID: <566840.r5325225194@nixpkgs.nixlore.dev>
In-Reply-To: <566840@nixpkgs.nixlore.dev>
References: <566840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566840#pullrequestreview-5325225194
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, the test failure is unrelated to this change

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566840 --tests`
Commit: `3fbe37278b147c6911e1796d51f1b5463ed95e7a`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- connman.tests.connman (connmanFull.tests.connman)

  ✅ 1 test built:

- eddie.tests.version

  ✅ 19 packages built:

- CuboCore.coretoppings
- amnezia-vpn
- calyx-vpn
- connman
- connmanFull
- connman_dmenu
- crowbar
- eddie
- ivpn-service
- kdePackages.plasma-mobile
- kdePackages.plasma-nm
- kdePackages.plasma-setup
- namespaced-openvpn
- networkmanager-openvpn
- nordvpn
- openvpn
- openvpn-auth-ldap
- pritunl-client
- riseup-vpn

---

connman.tests.connman
<pre>client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
!!! Test &quot;Can set up a wireless access point&quot; failed with error: &quot;action timed out after 900.50 seconds (timeout=900.0)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 18, in &lt;module&gt;
!!!     client.wait_until_succeeds(&quot;iw wlan0 info | grep -q nixos-test&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900.50 seconds (timeout=900.0)
cleanup
kill QemuMachine (pid 49)
client # qemu-system-aarch64: terminating on signal 15 from pid 41 (/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/bin/python3.14)
client # [2026-09-26T08:24:36Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-09-26T08:24:36Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-09-26T08:24:36Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 50)
router # qemu-system-aarch64: terminating on signal 15 from pid 41 (/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/bin/python3.14)
router # [2026-09-26T08:24:36Z INFO  virtiofsd] Client disconnected, shutting down
router # [2026-09-26T08:24:36Z INFO  virtiofsd] Client disconnected, shutting down
router # [2026-09-26T08:24:36Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.13 seconds)</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
