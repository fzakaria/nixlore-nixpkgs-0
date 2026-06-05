From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfding: 1.7.2 -> 1.8.0
Date: Fri, 05 Jun 2026 05:24:57 +0000
Message-ID: <528214.c4628502231@nixpkgs.nixlore.dev>
In-Reply-To: <528214@nixpkgs.nixlore.dev>
References: <528214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528214#issuecomment-4628502231
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528214 -p pdfding.passthru.tests.e2e`
Commit: [`993562f58438994b0a778c888baa2ee2b2e810ba`](https://github.com/NixOS/nixpkgs/commit/993562f58438994b0a778c888baa2ee2b2e810ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/993562f58438994b0a778c888baa2ee2b2e810ba..pull/528214/head))
Merge: [`e5c8c6c2601e14ca106bbd6e6fbfef6fe7647e95`](https://github.com/NixOS/nixpkgs/commit/e5c8c6c2601e14ca106bbd6e6fbfef6fe7647e95)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/26995634425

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
<pre>machine # [ 2668.831948] cat[1353]: pdfding/e2e/test_pdf_bulk_actions.py: 1 warning
machine # [ 2668.837806] cat[1353]: pdfding/e2e/test_pdf_details_e2e.py: 3 warnings
machine # [ 2668.838885] cat[1353]: pdfding/e2e/test_pdf_overview_e2e.py: 1 warning
machine # [ 2668.844368] cat[1353]:   /nix/store/iadxcpsbpsc2h86qp64mhbx30lxr1xwj-python3.13-django-5.2.14/lib/python3.13/site-packages/django/core/handlers/base.py:61: UserWarning: No directory at: /tmp/tmp.wRWGju5o9N/source/pdfding/staticfiles/
machine # [ 2668.846205] cat[1353]:     mw_instance = middleware(adapted_handler)
machine # [ 2668.847725] cat[1353]: -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
machine # [ 2668.853764] cat[1353]: =========================== short test summary info ============================
machine # [ 2668.855265] cat[1353]: FAILED pdfding/e2e/test_pdf_overview_e2e.py::NoPdfE2ETestCase::test_add_pdf_demo_mode
machine # [ 2668.861070] cat[1353]: !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
machine # [ 2668.862413] cat[1353]: ============ 1 failed, 51 passed, 10 warnings in 2391.50s (0:39:51) ============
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
