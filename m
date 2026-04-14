From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfding: 1.7.1 -> 1.7.2
Date: Tue, 14 Apr 2026 06:34:50 +0000
Message-ID: <509600.c4241731564@nixpkgs.nixlore.dev>
In-Reply-To: <509600@nixpkgs.nixlore.dev>
References: <509600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509600#issuecomment-4241731564
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509600 -p pdfding -p pdfding.passthru.tests`
Commit: [`8cc2abe524878642abc952642e9dff55950b3436`](https://github.com/NixOS/nixpkgs/commit/8cc2abe524878642abc952642e9dff55950b3436) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cc2abe524878642abc952642e9dff55950b3436..pull/509600/head))
Merge: [`ef5dcd4e1fc19082c726f8a2d3868367b56a344d`](https://github.com/NixOS/nixpkgs/commit/ef5dcd4e1fc19082c726f8a2d3868367b56a344d)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/24384094527

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pdfding.passthru.tests.e2e

  :white_check_mark: 5 packages built:

- pdfding
- pdfding.dist (pdfding.dist.dist)
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

---

Error logs: `x86_64-linux`

pdfding.passthru.tests.e2e
<pre>machine # [  695.838218] cat[1338]: RERUN pdfding/e2e/test_pdf_overview_sidebar_e2e.py::TagE2ETestCase::test_delete_tag_cancel
machine # [  695.841318] cat[1338]: RERUN pdfding/e2e/test_pdf_overview_sidebar_e2e.py::TagE2ETestCase::test_delete_tag_cancel
machine # [  695.844453] cat[1338]: =========================== short test summary info ============================
machine # [  695.847570] cat[1338]: FAILED pdfding/e2e/test_pdf_overview_sidebar_e2e.py::TagE2ETestCase::test_delete_tag_cancel
machine # [  695.852275] cat[1338]: !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
machine # [  695.855167] cat[1338]: ======= 1 failed, 73 passed, 11 warnings, 10 rerun in 648.61s (0:10:48) ========
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.succeed(&quot;tests_e2e | systemd-cat&quot;)
!!!
!!! RequestedAssertionFailed: command `tests_e2e | systemd-cat` failed (exit code 1)
cleanup
kill QemuMachine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- pdfding.passthru.tests.basic
- pdfding.passthru.tests.e2e
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

  :white_check_mark: 2 packages built:

- pdfding
- pdfding.dist (pdfding.dist.dist)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- pdfding.passthru.tests.basic
- pdfding.passthru.tests.e2e
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

  :white_check_mark: 2 packages built:

- pdfding
- pdfding.dist (pdfding.dist.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- pdfding.passthru.tests.basic
- pdfding.passthru.tests.e2e
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

  :white_check_mark: 2 packages built:

- pdfding
- pdfding.dist (pdfding.dist.dist)
