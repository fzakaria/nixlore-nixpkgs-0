From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] openvpn: 2.6.21 -> 2.6.23
Date: Sat, 26 Sep 2026 10:16:45 +0000
Message-ID: <567105.r5325583481@nixpkgs.nixlore.dev>
In-Reply-To: <567105@nixpkgs.nixlore.dev>
References: <567105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567105#pullrequestreview-5325583481
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, test failure is unrelated

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567105 --tests`
Commit: `09941bdb35dc26f787ea65187acb5fe9a8733011`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- connman.tests.connman (connmanFull.tests.connman)

  ✅ 1 test built:

- eddie.tests.version

  ✅ 20 packages built:

- CuboCore.coretoppings
- amnezia-vpn
- calyx-vpn
- connman
- connman-gtk
- connmanFull
- connman_dmenu
- crowbar
- eddie
- htb-toolkit
- ivpn-service
- kdePackages.plasma-mobile
- kdePackages.plasma-nm
- kdePackages.plasma-setup
- namespaced-openvpn
- networkmanager-openvpn
- openvpn
- openvpn-auth-ldap
- pritunl-client
- riseup-vpn

---

connman.tests.connman
<pre>client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
client # bash: line 1: iw: command not found
!!! Test &quot;Can set up a wireless access point&quot; failed with error: &quot;action timed out after 900.59 seconds (timeout=900)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 18, in &lt;module&gt;
!!!     client.wait_until_succeeds(&quot;iw wlan0 info | grep -q nixos-test&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900.59 seconds (timeout=900)
cleanup
kill QemuMachine (pid 16)
client # qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/76jq0mngg7m8zv5yjz1qgg0xspzi8x2w-python3-3.13.15/bin/python3.13)
kill QemuMachine (pid 17)
router # qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/76jq0mngg7m8zv5yjz1qgg0xspzi8x2w-python3-3.13.15/bin/python3.13)
(finished: cleanup, in 0.13 seconds)</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
