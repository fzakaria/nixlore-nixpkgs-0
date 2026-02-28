From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cucumber-expressions: 18.1.0 -> 19.0.0
Date: Sat, 28 Feb 2026 04:57:14 +0000
Message-ID: <495079.c3976388842@nixpkgs.nixlore.dev>
In-Reply-To: <495079@nixpkgs.nixlore.dev>
References: <495079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495079#issuecomment-3976388842
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495079`
Commit: `67ed87f988b219319079c79190bb50b678afe492`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- adafruit-nrfutil
- adafruit-nrfutil.dist

  :x: 9 packages failed to build:

- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.python-docx
- python314Packages.python-docx.dist
- python314Packages.sarif-tools
- python314Packages.sarif-tools.dist
- unstructured-api

  :white_check_mark: 28 packages built:

- behave (python313Packages.behave)
- behave.dist (python313Packages.behave.dist)
- codechecker
- codechecker.dist
- lue
- lue.dist
- python313Packages.allure-behave
- python313Packages.allure-behave.dist
- python313Packages.cucumber-expressions
- python313Packages.cucumber-expressions.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.python-docx
- python313Packages.python-docx.dist
- sarif-tools (python313Packages.sarif-tools)
- sarif-tools.dist (python313Packages.sarif-tools.dist)
- python313Packages.sismic
- python313Packages.sismic.dist
- python314Packages.allure-behave
- python314Packages.allure-behave.dist
- python314Packages.behave
- python314Packages.behave.dist
- python314Packages.cucumber-expressions
- python314Packages.cucumber-expressions.dist
- python314Packages.sismic
- python314Packages.sismic.dist
- typ2docx
- typ2docx.dist

---

Error logs: `x86_64-linux`

python314Packages.python-docx
<pre>error: cannot open connection to remote store &#x27;daemon&#x27;: error: read failed: Connection reset by peer</pre>
