From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.lix-required-mounts: init
Date: Sun, 06 Sep 2026 11:29:49 +0000
Message-ID: <559116.c5558916071@nixpkgs.nixlore.dev>
In-Reply-To: <559116@nixpkgs.nixlore.dev>
References: <559116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559116#issuecomment-5558916071
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559116 --package nixosTests.lix-required-mounts`
Commit: `d29c6a9f028c94421950b2edc0424a53b0d98dfe`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.lix-required-mounts

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.lix-required-mounts

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nixosTests.lix-required-mounts

---

nixosTests.lix-required-mounts
<pre>machine: must succeed: su person -l -c &#x27;nix-build /nix/store/cag65ff9vm57ff1rmm0j50pszygj2y0b-test-require-feature.nix --argstr feature supported-feature&#x27; &amp;&gt;/dev/console
machine # [   19.673125] systemd[1]: nix-daemon@0-1-779_780-1000.service: Deactivated successfully.
machine # [   19.676674] systemd[1]: nix-daemon@0-1-779_780-1000.service: Consumed 706ms CPU time over 2.003s wall clock time, 84.1M memory peak.
machine # [   19.682836] su[807]: Successful su for person by root
machine # [   19.689368] su[807]: pam_unix(su:session): session opened for user person(uid=1000) by (uid=0)
machine # [   19.727845] systemd[1]: Started Nix Daemon instance (PID 811/UID 1000).
machine # [   19.770358] nix-daemon[813]: remote pid 811 is user person (untrusted)
machine # [   20.796153] su[807]: pam_unix(su:session): session closed for user person
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 15, in &lt;module&gt;
!!!     person_do(&quot;nix-build /nix/store/cag65ff9vm57ff1rmm0j50pszygj2y0b-test-require-feature.nix --argstr feature supported-feature&quot;)
!!!   File &quot;&lt;string&gt;&quot;, line 8, in person_do
!!!     return machine.succeed(cmd)
!!!
!!! RequestedAssertionFailed: command `su person -l -c &#x27;nix-build /nix/store/cag65ff9vm57ff1rmm0j50pszygj2y0b-test-require-feature.nix --argstr feature supported-feature&#x27; &amp;&gt;/dev/console` failed (exit code 1)
cleanup
kill QemuMachine (pid 46)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.10 seconds)</pre>

---

nixosTests.lix-required-mounts
<pre>machine # [   18.144934] dhcpcd[718]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [   18.145083] dhcpcd[718]: eth0: adding route to 10.0.2.0/24
machine # [   18.145149] dhcpcd[718]: eth0: adding default route via 10.0.2.2
machine # [   18.309176] systemd[1]: Started DHCP Client.
machine # [   18.309629] systemd[1]: Reached target Multi-User System.
machine # [   18.310115] systemd[1]: Startup finished in 719ms (kernel) + 5.407s (initrd) + 12.182s (userspace) = 18.308s.
machine # [   19.174376] systemd[1]: nix-daemon@1-2-798_799-1000.service: Deactivated successfully.
machine # [   19.176568] su[796]: pam_unix(su:session): session closed for user person
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 15, in &lt;module&gt;
!!!     person_do(&quot;nix-build /nix/store/cag65ff9vm57ff1rmm0j50pszygj2y0b-test-require-feature.nix --argstr feature supported-feature&quot;)
!!!   File &quot;&lt;string&gt;&quot;, line 8, in person_do
!!!     return machine.succeed(cmd)
!!!
!!! RequestedAssertionFailed: command `su person -l -c &#x27;nix-build /nix/store/cag65ff9vm57ff1rmm0j50pszygj2y0b-test-require-feature.nix --argstr feature supported-feature&#x27; &amp;&gt;/dev/console` failed (exit code 1)
cleanup
kill QemuMachine (pid 46)
machine # qemu-system-aarch64: terminating on signal 15 from pid 39 (/nix/store/lfh101cfjj8p8npcari9hk0lbqi33yvh-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.16 seconds)</pre>

---

nixosTests.lix-required-mounts
<pre>machine: (finished: must succeed: su person -l -c &#x27;nix-build /nix/store/sahmnai68ds3vf0zsmz378c8jxv91v6z-ensure-path-not-present.nix --argstr feature supported-feature&#x27; &amp;&gt;/dev/console, in 10.14 seconds)
machine: must succeed: su person -l -c &#x27;nix-build /nix/store/cag65ff9vm57ff1rmm0j50pszygj2y0b-test-require-feature.nix --argstr feature supported-feature&#x27; &amp;&gt;/dev/console
machine # [   10.099100] su[716]: Successful su for person by root
machine # [   10.103741] su[716]: pam_unix(su:session): session opened for user person(uid=1000) by (uid=0)
machine # [   10.146074] systemd[1]: Started Nix Daemon instance (PID 718/UID 1000).
machine # [   10.192999] nix-daemon[720]: remote pid 718 is user person (untrusted)
machine # [   11.691548] su[716]: pam_unix(su:session): session closed for user person
machine # [   11.692604] systemd[1]: nix-daemon@1-2-718_719-1000.service: Deactivated successfully.
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 15, in &lt;module&gt;
!!!     person_do(&quot;nix-build /nix/store/cag65ff9vm57ff1rmm0j50pszygj2y0b-test-require-feature.nix --argstr feature supported-feature&quot;)
!!!   File &quot;&lt;string&gt;&quot;, line 8, in person_do
!!!     return machine.succeed(cmd)
!!!
!!! RequestedAssertionFailed: command `su person -l -c &#x27;nix-build /nix/store/cag65ff9vm57ff1rmm0j50pszygj2y0b-test-require-feature.nix --argstr feature supported-feature&#x27; &amp;&gt;/dev/console` failed (exit code 1)
cleanup
kill QemuMachine (pid 13888)
machine # qemu-system-aarch64: terminating on signal 15 from pid 13885 (&lt;unknown process&gt;)
(finished: cleanup, in 0.00 seconds)</pre>
