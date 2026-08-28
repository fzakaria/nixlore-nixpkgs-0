From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Fri, 28 Aug 2026 08:24:17 +0000
Message-ID: <498938.c5450215530@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#issuecomment-5450215530
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498938 --package tests.writers.bin`
Commit: `574144cb7375d6b8fb2601cca20230bcd602c7ef`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.writers.bin.js

  :white_check_mark: 10 packages built:

- tests.writers.bin.babashka
- tests.writers.bin.bash
- tests.writers.bin.dash
- tests.writers.bin.fish
- tests.writers.bin.guile
- tests.writers.bin.haskell
- tests.writers.bin.nim
- tests.writers.bin.perl
- tests.writers.bin.python3
- tests.writers.bin.rust

Build failure due to `nodejs-slim` dependency https://github.com/NixOS/nixpkgs/issues/548402
