From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] nextcloud35: init at 35.0.0
Date: Sun, 20 Sep 2026 09:20:57 +0000
Message-ID: <565152.c5748917535@nixpkgs.nixlore.dev>
In-Reply-To: <565152@nixpkgs.nixlore.dev>
References: <565152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565152#issuecomment-5748917535
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565152 --package nextcloud35.passthru.tests`
Commit: `a805ec0c00ac5de97e07fbe7104d0e7a3e1c706b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nextcloud35.passthru.tests.with-declarative-redis-and-secrets35
- nextcloud35.passthru.tests.with-postgresql-and-redis35

  :white_check_mark: 5 packages built:

- nextcloud35.passthru.tests.basic35
- nextcloud35.passthru.tests.with-mail35
- nextcloud35.passthru.tests.with-mysql-and-memcached35
- nextcloud35.passthru.tests.with-objectstore35
- nextcloud35.passthru.tests.without-admin-user35

---

nextcloud35.passthru.tests.with-declarative-redis-and-secrets35
<pre>nextcloud # [  888.979630] systemd[1]: nextcloud-notify_push_setup.service: Scheduled restart job, restart counter is at 97.
nextcloud # [  888.991610] systemd[1]: Starting nextcloud-notify_push_setup.service...
nextcloud # [  891.275817] nextcloud-occ[7972]:
nextcloud # [  891.279860] nextcloud-occ[7972]:   There are no commands defined in the &quot;notify_push&quot; namespace.
nextcloud # [  891.285620] nextcloud-occ[7972]:
nextcloud # [  891.352646] systemd[1]: nextcloud-notify_push_setup.service: Main process exited, code=exited, status=1/FAILURE
nextcloud # [  891.357765] systemd[1]: nextcloud-notify_push_setup.service: Failed with result &#x27;exit-code&#x27;.
nextcloud # [  896.388629] systemd[1]: nextcloud-notify_push_setup.service: Scheduled restart job, restart counter is at 98.
nextcloud # [  896.400604] systemd[1]: Starting nextcloud-notify_push_setup.service...
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     nextcloud.wait_for_unit(&quot;multi-user.target&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900.34 seconds (timeout=900)
cleanup
kill QemuMachine (pid 17)
client # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/9r02ykx9y35lf4gk6gc30gnag1y8ncp7-python3-3.13.15/bin/python3.13)
kill QemuMachine (pid 16)
nextcloud # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/9r02ykx9y35lf4gk6gc30gnag1y8ncp7-python3-3.13.15/bin/python3.13)
(finished: cleanup, in 0.34 seconds)</pre>

nextcloud35.passthru.tests.with-postgresql-and-redis35
<pre>nextcloud # [  888.896916] systemd[1]: nextcloud-notify_push_setup.service: Main process exited, code=exited, status=1/FAILURE
nextcloud # [  888.902679] systemd[1]: nextcloud-notify_push_setup.service: Failed with result &#x27;exit-code&#x27;.
nextcloud # [  893.967723] systemd[1]: nextcloud-notify_push_setup.service: Scheduled restart job, restart counter is at 97.
nextcloud # [  893.981758] systemd[1]: Starting nextcloud-notify_push_setup.service...
nextcloud # [  896.218932] nextcloud-occ[8022]:
nextcloud # [  896.221958] nextcloud-occ[8022]:   There are no commands defined in the &quot;notify_push&quot; namespace.
nextcloud # [  896.224125] nextcloud-occ[8022]:
nextcloud # [  896.258202] systemd[1]: nextcloud-notify_push_setup.service: Main process exited, code=exited, status=1/FAILURE
nextcloud # [  896.259792] systemd[1]: nextcloud-notify_push_setup.service: Failed with result &#x27;exit-code&#x27;.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     nextcloud.wait_for_unit(&quot;multi-user.target&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900.62 seconds (timeout=900)
cleanup
kill QemuMachine (pid 17)
client # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/9r02ykx9y35lf4gk6gc30gnag1y8ncp7-python3-3.13.15/bin/python3.13)
kill QemuMachine (pid 16)
nextcloud # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/9r02ykx9y35lf4gk6gc30gnag1y8ncp7-python3-3.13.15/bin/python3.13)
(finished: cleanup, in 0.25 seconds)</pre>
