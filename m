From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.whenever: 0.10.5 -> 0.11.0
Date: Wed, 04 Nov 2026 15:54:22 +0000
Message-ID: <582922.c6635272548@nixpkgs.nixlore.dev>
In-Reply-To: <582922@nixpkgs.nixlore.dev>
References: <582922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582922#issuecomment-6635272548
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabled the suite: 6123 pass. Benchmarks are excluded (they need pytest-benchmark) and `test_import_does_not_load_typing_extensions` is deselected because it runs `python -I`, which ignores PYTHONPATH.

`nixpkgs-review` also flagged `prefect` (upstream caps `whenever<0.11`) and `osxphotos`. I added a `whenever` relax to `prefect`; `osxphotos` fails on its `wrapt<2` pin, which is unrelated to this PR.
