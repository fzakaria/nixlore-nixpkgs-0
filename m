From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zulip: 0.9.0 -> 0.9.1
Date: Tue, 14 Oct 2025 16:12:08 +0000
Message-ID: <451868.c3402651936@nixpkgs.nixlore.dev>
In-Reply-To: <451868@nixpkgs.nixlore.dev>
References: <451868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451868#issuecomment-3402651936
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451868`
Commit: `27d384a5ee33b71d97e3f39cece5e6a7b7b6b5a9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- zulip-term
- zulip-term.dist

  :white_check_mark: 20 packages built:

- matrix-zulip-bridge
- matrix-zulip-bridge.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python312Packages.zulip
- python312Packages.zulip.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.zulip
- python313Packages.zulip.dist
- visidata
- visidata.dist

---

Error logs: `x86_64-linux`

zulip-term
<pre>XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-X-x] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-X-spaced_text] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-X-single] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-X-double] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-spaced_title-x] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-spaced_title-spaced_text] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-spaced_title-single] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-spaced_title-double] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-single-x] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-single-spaced_text] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-single-single] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-single-double] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-double-x] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-double-spaced_text] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-double-single] - WSL notify disabled
XFAIL tests/platform_code/test_platform_code.py::test_notify_quotes[WSL-2-double-double] - WSL notify disabled
XFAIL tests/ui/test_ui_tools.py::TestMessageBox::test_transform_content[quoted level 1-3] - rendered_bug
XFAIL tests/ui/test_ui_tools.py::TestMessageBox::test_transform_content[quoted with links level 1-3-1] - rendered_bug
SKIPPED [3] tests/ui_tools/test_popups.py:768: button already selected
==== 5 failed, 2413 passed, 3 skipped, 19 xfailed, 1632 warnings in 24.73s =====</pre>
