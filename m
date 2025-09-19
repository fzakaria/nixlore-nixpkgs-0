From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.2.12 -> 2.2.13
Date: Fri, 19 Sep 2025 13:50:14 +0000
Message-ID: <444353.c3312284042@nixpkgs.nixlore.dev>
In-Reply-To: <444353@nixpkgs.nixlore.dev>
References: <444353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444353#issuecomment-3312284042
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444353 --additional-package miniflux.tests`
Commit: `5b51042ff5453fc3a998a89e6b0b248fde76f1df`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- miniflux.tests

  :white_check_mark: 1 package built:

- miniflux

---
### `aarch64-linux`

  :x: 1 package failed to build:

- miniflux.tests

  :white_check_mark: 1 package built:

- miniflux

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- miniflux.tests

  :white_check_mark: 1 package built:

- miniflux

---

Error logs: `x86_64-linux`

miniflux.tests
<pre>default: (finished: must succeed: curl &#x27;http://localhost:8080/v1/me&#x27; -u &#x27;admin:password&#x27; -H Content-Type:application/json | grep &#x27;&quot;is_admin&quot;:true&#x27;, in 0.15 seconds)
default: must fail: journalctl -b --no-pager --grep &quot;^audit: .*apparmor=\&quot;DENIED\&quot;&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 15, in &lt;module&gt;
!!!     runTest(default, 8080, &quot;admin:password&quot;)
!!!   File &quot;&lt;string&gt;&quot;, line 8, in runTest
!!!     machine.fail(&#x27;journalctl -b --no-pager --grep &quot;^audit: .*apparmor=\\&quot;DENIED\\&quot;&quot;&#x27;)
!!!
!!! RequestedAssertionFailed: command `journalctl -b --no-pager --grep &quot;^audit: .*apparmor=\&quot;DENIED\&quot;&quot;` unexpectedly succeeded
cleanup
kill machine (pid 56)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill machine (pid 78)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill machine (pid 33)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.03 seconds)</pre>
