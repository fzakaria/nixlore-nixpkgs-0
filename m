From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfding: 1.5.1 -> 1.7.1
Date: Wed, 04 Mar 2026 10:52:59 +0000
Message-ID: <496164.c3996755282@nixpkgs.nixlore.dev>
In-Reply-To: <496164@nixpkgs.nixlore.dev>
References: <496164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496164#issuecomment-3996755282
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496164 --package pdfding.passthru.tests`
Commit: [`ae04873c6e09cee813ecbfe8962c36212aef31bd`](https://github.com/NixOS/nixpkgs/commit/ae04873c6e09cee813ecbfe8962c36212aef31bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae04873c6e09cee813ecbfe8962c36212aef31bd..pull/496164/head))
Merge: [`1c717b42cac90474da86e64b3e3f18785ae8f7f9`](https://github.com/NixOS/nixpkgs/commit/1c717b42cac90474da86e64b3e3f18785ae8f7f9)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22664694389

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pdfding.passthru.tests.e2e

  :white_check_mark: 3 packages built:

- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

---

Error logs: `x86_64-linux`

pdfding.passthru.tests.e2e
<pre>machine # [  684.168702] /nix/store/hlxw[943]: RERUN pdfding/e2e/test_pdf_overview_sidebar_e2e.py::TagE2ETestCase::test_delete_tag_cancel
machine # [  684.172483] /nix/store/hlxw[943]: RERUN pdfding/e2e/test_pdf_overview_sidebar_e2e.py::TagE2ETestCase::test_delete_tag_cancel
machine # [  684.177466] /nix/store/hlxw[943]: RERUN pdfding/e2e/test_pdf_overview_sidebar_e2e.py::TagE2ETestCase::test_delete_tag_cancel
machine # [  684.181260] /nix/store/hlxw[943]: =========================== short test summary info ============================
machine # [  684.184968] /nix/store/hlxw[943]: FAILED pdfding/e2e/test_pdf_overview_sidebar_e2e.py::TagE2ETestCase::test_delete_tag_cancel
machine # [  684.189689] /nix/store/hlxw[943]: !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
machine # [  684.193680] /nix/store/hlxw[943]: ======= 1 failed, 73 passed, 11 warnings, 10 rerun in 642.64s (0:10:42) ========
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.succeed(&quot;tests_e2e | systemd-cat&quot;)
!!!
!!! RequestedAssertionFailed: command `tests_e2e | systemd-cat` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pdfding.passthru.tests.e2e

  :white_check_mark: 3 packages built:

- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

---

Error logs: `aarch64-linux`

pdfding.passthru.tests.e2e
<pre>machine # [ 2263.496608] /nix/store/jp7x[967]:   /nix/store/b3h57421hmisha8q5qq6q9qiyh74myf7-python3.13-django-5.2.11/lib/python3.13/site-packages/django/core/handlers/base.py:61: UserWarning: No directory at: /tmp/tmp.14XsrAqYcB/source/pdfding/staticfiles/
machine # [ 2263.498042] /nix/store/jp7x[967]:     mw_instance = middleware(adapted_handler)
machine # [ 2263.499730] /nix/store/jp7x[967]: -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
machine # [ 2263.505681] /nix/store/jp7x[967]: =========================== short test summary info ============================
machine # [ 2263.506965] /nix/store/jp7x[967]: FAILED pdfding/e2e/test_pdf_overview_e2e.py::NoPdfE2ETestCase::test_add_pdf_demo_mode
machine # [ 2263.512687] /nix/store/jp7x[967]: !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
machine # [ 2263.513935] /nix/store/jp7x[967]: ============ 1 failed, 45 passed, 9 warnings in 2059.44s (0:34:19) =============
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.succeed(&quot;tests_e2e | systemd-cat&quot;)
!!!
!!! RequestedAssertionFailed: command `tests_e2e | systemd-cat` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)</pre>
