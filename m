From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Tue, 31 Mar 2026 19:49:28 +0000
Message-ID: <496960.c4165061670@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4165061670
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496960`
Commit: `3d8139e61de8c871e61ea685ee2a2f08b1ec7603`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 31 packages failed to build:

- auto-editor
- balls
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- mosdepth
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimdow
- nimlangserver
- nimlsp
- nimmm
- nitch
- nitter
- nph
- nrpl
- promexplorer
- snekim
- swaycwd
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

  :white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim

  :white_check_mark: 22 packages built:

- auto-editor
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nitter
- nixpkgs-manual
- nph
- promexplorer
- snekim
- tests.lib-tests
- tridactyl-native

---

Error logs: `x86_64-linux`

nim-unwrapped
<pre>CC: sem.nim
CC: reorder.nim
CC: depends.nim
CC: sourcemap.nim
CC: jsgen.nim
CC: lists.nim
CC: packages/docutils/rstast.nim
CC: packages/docutils/dochelpers.nim
CC: packages/docutils/rstidx.nim
CC: packages/docutils/highlite.nim
CC: packages/docutils/rst.nim
CC: packages/docutils/rstgen.nim
CC: typesrenderer.nim
CC: renderverbatim.nim
CC: xmltree.nim
CC: uri.nim
CC: docgen.nim
CC: docgen2.nim
CC: ic/replayer.nim
FAILURE</pre>
