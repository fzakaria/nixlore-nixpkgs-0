From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] pdfding: 1.7.2 -> 1.8.0
Date: Fri, 05 Jun 2026 10:08:49 +0000
Message-ID: <528306.c4630439418@nixpkgs.nixlore.dev>
In-Reply-To: <528306@nixpkgs.nixlore.dev>
References: <528306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528306#issuecomment-4630439418
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528306 -p pdfding.passthru.tests.e2e`
Commit: [`e39795df10c018240b00a5efb76a013139242a3b`](https://github.com/NixOS/nixpkgs/commit/e39795df10c018240b00a5efb76a013139242a3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e39795df10c018240b00a5efb76a013139242a3b..pull/528306/head))
Merge: [`ffbc028ca68c1909bccf2ccc7e6da434dc074fd0`](https://github.com/NixOS/nixpkgs/commit/ffbc028ca68c1909bccf2ccc7e6da434dc074fd0)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/27006434779

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pdfding.passthru.tests.e2e

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pdfding.passthru.tests.e2e

---

Error logs: `aarch64-linux`

pdfding.passthru.tests.e2e
<pre>machine # [ 2902.385758] cat[1355]: pdfding/e2e/test_pdf_bulk_actions.py: 1 warning
machine # [ 2902.386891] cat[1355]: pdfding/e2e/test_pdf_details_e2e.py: 3 warnings
machine # [ 2902.387978] cat[1355]: pdfding/e2e/test_pdf_overview_e2e.py: 1 warning
machine # [ 2902.394756] cat[1355]:   /nix/store/iadxcpsbpsc2h86qp64mhbx30lxr1xwj-python3.13-django-5.2.14/lib/python3.13/site-packages/django/core/handlers/base.py:61: UserWarning: No directory at: /tmp/tmp.otEVPSSUi3/source/pdfding/staticfiles/
machine # [ 2902.400561] cat[1355]:     mw_instance = middleware(adapted_handler)
machine # [ 2902.401863] cat[1355]: -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
machine # [ 2902.403079] cat[1355]: =========================== short test summary info ============================
machine # [ 2902.408534] cat[1355]: FAILED pdfding/e2e/test_pdf_overview_e2e.py::NoPdfE2ETestCase::test_add_pdf_demo_mode
machine # [ 2902.410130] cat[1355]: !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
machine # [ 2902.411281] cat[1355]: ============ 1 failed, 51 passed, 10 warnings in 2595.93s (0:43:15) ============
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.succeed(&quot;tests_e2e | systemd-cat&quot;)
!!!
!!! RequestedAssertionFailed: command `tests_e2e | systemd-cat` failed (exit code 1)
cleanup
kill QemuMachine (pid 13)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.10 seconds)</pre>
