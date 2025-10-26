From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-lts: 11.0.6 -> 11.0.7, forgejo: 13.0.1 -> 13.0.2
Date: Sun, 26 Oct 2025 15:18:51 +0000
Message-ID: <455845.c3448623788@nixpkgs.nixlore.dev>
In-Reply-To: <455845@nixpkgs.nixlore.dev>
References: <455845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455845#issuecomment-3448623788
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455845 --additional-package forgejo.tests --additional-package forgejo-lts.tests`
Commit: `eb51b9a531e082b5c8bbe3f7abb85550692df9b6`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- forgejo
- forgejo-lts
- forgejo-lts.data
- forgejo-lts.tests.mysql
- forgejo-lts.tests.postgres
- forgejo-lts.tests.sqlite3
- forgejo.data
- forgejo.tests.mysql
- forgejo.tests.postgres
- forgejo.tests.sqlite3

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- forgejo-lts.tests.mysql
- forgejo-lts.tests.postgres
- forgejo-lts.tests.sqlite3
- forgejo.tests.postgres
- forgejo.tests.sqlite3

  :white_check_mark: 5 packages built:

- forgejo
- forgejo-lts
- forgejo-lts.data
- forgejo.data
- forgejo.tests.mysql

---

Error logs: `aarch64-linux`

forgejo-lts.tests.mysql
<pre>server # Failed to restart sysinit-reactivation.target: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
server # Error: Failed to get unit dbus.service
server #
server # Caused by:
server #     Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
server: output: setting up /etc...

!!! Test &quot;Testing runner registration and action workflow&quot; failed with error: &quot;command `/nix/store/qmjlz89bih0k6p5v5jy0mydczkgp8k1s-nixos-system-server-test/specialisation/runner/bin/switch-to-configuration test` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 87, in &lt;module&gt;
!!!     server.succeed(&quot;/nix/store/qmjlz89bih0k6p5v5jy0mydczkgp8k1s-nixos-system-server-test/specialisation/runner/bin/switch-to-configuration test&quot;)
!!!
!!! RequestedAssertionFailed: command `/nix/store/qmjlz89bih0k6p5v5jy0mydczkgp8k1s-nixos-system-server-test/specialisation/runner/bin/switch-to-configuration test` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
kill machine (pid 29)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 2.09 seconds)</pre>

forgejo-lts.tests.postgres
<pre>server # Failed to restart sysinit-reactivation.target: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
server # Error: Failed to get unit dbus.service
server #
server # Caused by:
server #     Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
server: output: setting up /etc...

!!! Test &quot;Testing runner registration and action workflow&quot; failed with error: &quot;command `/nix/store/2s9xj3jjkkai8l7yyx1yl7h4dclbfbbr-nixos-system-server-test/specialisation/runner/bin/switch-to-configuration test` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 87, in &lt;module&gt;
!!!     server.succeed(&quot;/nix/store/2s9xj3jjkkai8l7yyx1yl7h4dclbfbbr-nixos-system-server-test/specialisation/runner/bin/switch-to-configuration test&quot;)
!!!
!!! RequestedAssertionFailed: command `/nix/store/2s9xj3jjkkai8l7yyx1yl7h4dclbfbbr-nixos-system-server-test/specialisation/runner/bin/switch-to-configuration test` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
kill machine (pid 29)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 4.27 seconds)</pre>

forgejo-lts.tests.sqlite3
<pre>server # [  911.288989] systemd[1]: suid-sgid-wrappers.service: Consumed 1.747s CPU time, 3.2M memory peak.
server # the following new units were started: forgejo-dump.timer
server # [  912.497612] nixos[2911]: switching to system configuration /nix/store/1fzfx1ka23qhrcsndcqxb34fk1wj43za-nixos-system-server-test failed (status 4)
server: output: setting up /etc...

!!! Test &quot;Testing backup service&quot; failed with error: &quot;command `/nix/store/wwlalf9q27i33n6pgp7czpf4irrmvk5d-nixos-system-server-test/specialisation/dump/bin/switch-to-configuration test` failed (exit code 4)&quot;
client # [  920.737588] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
client # [  920.765106] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 133, in &lt;module&gt;
!!!     server.succeed(&quot;/nix/store/wwlalf9q27i33n6pgp7czpf4irrmvk5d-nixos-system-server-test/specialisation/dump/bin/switch-to-configuration test&quot;)
!!!
!!! RequestedAssertionFailed: command `/nix/store/wwlalf9q27i33n6pgp7czpf4irrmvk5d-nixos-system-server-test/specialisation/dump/bin/switch-to-configuration test` failed (exit code 4)
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
kill machine (pid 29)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 2.54 seconds)</pre>

forgejo.tests.postgres
<pre>server # [  609.962592] postgresql-setup-start[2051]: CREATE DATABASE
server # [  610.209724] postgresql-setup-start[2061]: CREATE ROLE
server # [  610.313047] postgresql-setup-start[2063]: ALTER ROLE
server # [  610.562859] postgresql-setup-start[2065]: ALTER DATABASE
server # [  610.619698] systemd[1]: Finished PostgreSQL Setup Scripts.
server # [  610.630568] systemd[1]: Reached target PostgreSQL.
server # [  610.634561] systemd[1]: Reached target Multi-User System.
server # [  610.646837] systemd[1]: Startup finished in 58.434s (kernel) + 9min 12.211s (userspace) = 10min 10.646s.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 15, in &lt;module&gt;
!!!     server.wait_for_unit(&quot;forgejo.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;forgejo.service&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
kill machine (pid 32)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 2.99 seconds)</pre>

forgejo.tests.sqlite3
<pre>server # [  716.799597] systemd[1]: Reloading finished in 23307 ms.
server # Error: Failed to get unit dbus.service
server #
server # Caused by:
server #     Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
server: output: setting up /etc...

!!! Test &quot;Testing runner registration and action workflow&quot; failed with error: &quot;command `/nix/store/8x551qpjsag36k1kmaz3df476rcd4xvx-nixos-system-server-test/specialisation/runner/bin/switch-to-configuration test` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 87, in &lt;module&gt;
!!!     server.succeed(&quot;/nix/store/8x551qpjsag36k1kmaz3df476rcd4xvx-nixos-system-server-test/specialisation/runner/bin/switch-to-configuration test&quot;)
!!!
!!! RequestedAssertionFailed: command `/nix/store/8x551qpjsag36k1kmaz3df476rcd4xvx-nixos-system-server-test/specialisation/runner/bin/switch-to-configuration test` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
kill machine (pid 30)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 3.91 seconds)</pre>
