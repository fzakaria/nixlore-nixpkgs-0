From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfding: 1.7.2 -> 1.8.0
Date: Fri, 05 Jun 2026 06:39:54 +0000
Message-ID: <528214.c4628898053@nixpkgs.nixlore.dev>
In-Reply-To: <528214@nixpkgs.nixlore.dev>
References: <528214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528214#issuecomment-4628898053
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528214 -p pdfding.passthru.tests.e2e`
Commit: [`48d341a797f9c594a55fc6c1f8d3a7cb9ae01d05`](https://github.com/NixOS/nixpkgs/commit/48d341a797f9c594a55fc6c1f8d3a7cb9ae01d05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48d341a797f9c594a55fc6c1f8d3a7cb9ae01d05..pull/528214/head))
Merge: [`0cb3b7fae7715ab20d6f46b26a6e4e761a0e4f1f`](https://github.com/NixOS/nixpkgs/commit/0cb3b7fae7715ab20d6f46b26a6e4e761a0e4f1f)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/26998077582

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
<pre>machine # [ 2599.083906] cat[1334]: pdfding/e2e/test_pdf_bulk_actions.py: 1 warning
machine # [ 2599.089782] cat[1334]: pdfding/e2e/test_pdf_details_e2e.py: 3 warnings
machine # [ 2600.190401] cat[1334]: pdfding/e2e/test_pdf_overview_e2e.py: 1 warning
machine # [ 2600.193633] cat[1334]:   /nix/store/iadxcpsbpsc2h86qp64mhbx30lxr1xwj-python3.13-django-5.2.14/lib/python3.13/site-packages/django/core/handlers/base.py:61: UserWarning: No directory at: /tmp/tmp.wq0YkzBmKE/source/pdfding/staticfiles/
machine # [ 2600.195156] cat[1334]:     mw_instance = middleware(adapted_handler)
machine # [ 2600.200980] cat[1334]: -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
machine # [ 2600.202391] cat[1334]: =========================== short test summary info ============================
machine # [ 2600.203437] cat[1334]: FAILED pdfding/e2e/test_pdf_overview_e2e.py::NoPdfE2ETestCase::test_add_pdf_demo_mode
machine # [ 2600.213058] cat[1334]: !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
machine # [ 2600.214360] cat[1334]: ============ 1 failed, 51 passed, 10 warnings in 2319.27s (0:38:39) ============
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.succeed(&quot;tests_e2e | systemd-cat&quot;)
!!!
!!! RequestedAssertionFailed: command `tests_e2e | systemd-cat` failed (exit code 1)
cleanup
kill QemuMachine (pid 13)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.11 seconds)</pre>
