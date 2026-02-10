From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpaper: enable tests
Date: Tue, 10 Feb 2026 16:47:14 +0000
Message-ID: <489012.c3879286082@nixpkgs.nixlore.dev>
In-Reply-To: <489012@nixpkgs.nixlore.dev>
References: <489012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489012#issuecomment-3879286082
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489012`
Commit: [`e0c7a613444b54f6f55a1cc120ef0d47849b273e`](https://github.com/NixOS/nixpkgs/commit/e0c7a613444b54f6f55a1cc120ef0d47849b273e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0c7a613444b54f6f55a1cc120ef0d47849b273e..pull/489012/head))
Merge: [`4c619d1b15f41c6a55be03184ad9cd10ef4ba7a6`](https://github.com/NixOS/nixpkgs/commit/4c619d1b15f41c6a55be03184ad9cd10ef4ba7a6)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21872823429

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- gscan2pdf
- gscan2pdf.man

  :white_check_mark: 9 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfsandwich
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- unpaper
- unpaper.man

---

Error logs: `x86_64-linux`

gscan2pdf
<pre>t/91_critic.t ................................. skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.
t/99_pod.t ....................................
t/99_pod.t .................................... 1/29

t/99_pod.t .................................... ok

Test Summary Report
-------------------
t/1601_import_DjVu.t                        (Wstat: 65280 (exited 255) Tests: 12 Failed: 1)
  Failed test:  12
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 11 tests but ran 12.
t/1604_import_multipage_DjVu.t              (Wstat: 65280 (exited 255) Tests: 3 Failed: 1)
  Failed test:  3
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 2 tests but ran 3.
Files=245, Tests=1181, 1107 wallclock secs ( 0.96 usr  0.38 sys + 352.36 cusr 126.56 csys = 480.26 CPU)
Result: FAIL
Failed 2/245 test programs. 2/1181 subtests failed.
make: *** [Makefile:944: test_dynamic] Error 255</pre>

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- gscan2pdf
- gscan2pdf.man
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfsandwich
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- unpaper
- unpaper.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 6 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- unpaper
- unpaper.man
