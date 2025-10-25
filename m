From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2025.7 -> 2026.1
Date: Sat, 25 Oct 2025 14:06:24 +0000
Message-ID: <426555.c3446740382@nixpkgs.nixlore.dev>
In-Reply-To: <426555@nixpkgs.nixlore.dev>
References: <426555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426555#issuecomment-3446740382
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426555`
Commit: [`87bcdb88836c092815848708c6ba7bf5388bd626`](https://github.com/NixOS/nixpkgs/commit/87bcdb88836c092815848708c6ba7bf5388bd626) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87bcdb88836c092815848708c6ba7bf5388bd626..pull/426555/head))
Merge: [`f0b4f5f0054ccb4ce5e8d698e7e7b1d18588a769`](https://github.com/NixOS/nixpkgs/commit/f0b4f5f0054ccb4ce5e8d698e7e7b1d18588a769)

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18802084218

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- ostree.passthru.tests.installedTests
- ostree.passthru.tests.musl
- ostree.passthru.tests.musl.dev (ostree.passthru.tests.musl.dev.dev, ostree.passthru.tests.musl.dev.installedTests, ostree.passthru.tests.musl.dev.man)
- ostree.passthru.tests.musl.installedTests (ostree.passthru.tests.musl.installedTests.dev, ostree.passthru.tests.musl.installedTests.installedTests, ostree.passthru.tests.musl.installedTests.man)
- ostree.passthru.tests.musl.man (ostree.passthru.tests.musl.man.dev, ostree.passthru.tests.musl.man.installedTests, ostree.passthru.tests.musl.man.man)

  :white_check_mark: 4 packages built:

- ostree.passthru.tests.ostree-full
- ostree.passthru.tests.ostree-full.dev (ostree.passthru.tests.ostree-full.dev.dev, ostree.passthru.tests.ostree-full.dev.installedTests, ostree.passthru.tests.ostree-full.dev.man)
- ostree.passthru.tests.ostree-full.installedTests (ostree.passthru.tests.ostree-full.installedTests.dev, ostree.passthru.tests.ostree-full.installedTests.installedTests, ostree.passthru.tests.ostree-full.installedTests.man)
- ostree.passthru.tests.ostree-full.man (ostree.passthru.tests.ostree-full.man.dev, ostree.passthru.tests.ostree-full.man.installedTests, ostree.passthru.tests.ostree-full.man.man)

---

Error logs: `x86_64-linux`

ostree.passthru.tests.installedTests
<pre>ok 2 /bootconfig-parser/tries/invalid
# End of tries tests
# End of bootconfig-parser tests
PASS: libostree/test-bootconfig-parser-internals.test
SUMMARY: total=138; passed=134; skipped=0; failed=4; user=108.0s; system=140.0s; maxrss=404260
FAIL: libostree/test-admin-deploy-uboot.sh.test (Child process exited with code 127)
FAIL: libostree/test-admin-deploy-grub2.sh.test (Child process exited with code 127)
FAIL: libostree/test-admin-deploy-syslinux.sh.test (Child process exited with code 127)
FAIL: libostree/test-admin-deploy-none.sh.test (Child process exited with code 127)

!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
!!!     machine.succeed(
!!!
!!! RequestedAssertionFailed: command `gnome-desktop-testing-runner  -d &#x27;/nix/store/z7ig8ywmlzfigq3xraamqgigxjs41gh0-ostree-2025.6-installedTests/share&#x27;` failed (exit code 2)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ostree.passthru.tests.installedTests

  :white_check_mark: 8 packages built:

- ostree.passthru.tests.musl
- ostree.passthru.tests.musl.dev (ostree.passthru.tests.musl.dev.dev, ostree.passthru.tests.musl.dev.installedTests, ostree.passthru.tests.musl.dev.man)
- ostree.passthru.tests.musl.installedTests (ostree.passthru.tests.musl.installedTests.dev, ostree.passthru.tests.musl.installedTests.installedTests, ostree.passthru.tests.musl.installedTests.man)
- ostree.passthru.tests.musl.man (ostree.passthru.tests.musl.man.dev, ostree.passthru.tests.musl.man.installedTests, ostree.passthru.tests.musl.man.man)
- ostree.passthru.tests.ostree-full
- ostree.passthru.tests.ostree-full.dev (ostree.passthru.tests.ostree-full.dev.dev, ostree.passthru.tests.ostree-full.dev.installedTests, ostree.passthru.tests.ostree-full.dev.man)
- ostree.passthru.tests.ostree-full.installedTests (ostree.passthru.tests.ostree-full.installedTests.dev, ostree.passthru.tests.ostree-full.installedTests.installedTests, ostree.passthru.tests.ostree-full.installedTests.man)
- ostree.passthru.tests.ostree-full.man (ostree.passthru.tests.ostree-full.man.dev, ostree.passthru.tests.ostree-full.man.installedTests, ostree.passthru.tests.ostree-full.man.man)
