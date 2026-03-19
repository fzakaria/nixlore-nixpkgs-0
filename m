From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Thu, 19 Mar 2026 12:42:50 +0000
Message-ID: <497015.c4089872224@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#issuecomment-4089872224
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but I’m still unable to build it locally on x86_64-linux using `nixpkgs-review` or with `gh co 497015 && nix build --no-link '.#nixosTests.litellm'`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497015 --package nixosTests.litellm`
Commit: `fe52420740eae3ab4afa540c0c0c0aef849e73c8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.litellm

---

Error logs: `x86_64-linux`

nixosTests.litellm
<pre>machine # [    9.139784] systemd[1]: litellm.service: Failed with result &#x27;exit-code&#x27;.
machine # [    9.140298] systemd[1]: litellm.service: Consumed 2.573s CPU time over 6.167s wall clock time, 304.5M memory peak.
machine # [    9.587292] dhcpcd[757]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [    9.588691] dhcpcd[757]: eth0: adding route to 10.0.2.0/24
machine # [    9.589985] dhcpcd[757]: eth0: adding default route via 10.0.2.2
machine # [    9.642311] systemd[1]: Started DHCP Client.
machine # [    9.642988] systemd[1]: Reached target Multi-User System.
machine # [    9.643694] systemd[1]: Startup finished in 1.137s (kernel) + 8.506s (userspace) = 9.643s.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     machine.wait_for_open_port(8080)
!!!
!!! RequestedAssertionFailed: action timed out after 900.46 seconds (timeout=900)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.02 seconds)</pre>

[nixosTests.litellm-x86_64-linux.log](https://github.com/user-attachments/files/26114727/nixosTests.litellm-x86_64-linux.log)
