From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20260322 -> 20260422
Date: Fri, 24 Apr 2026 18:22:59 +0000
Message-ID: <512845.c4315381689@nixpkgs.nixlore.dev>
In-Reply-To: <512845@nixpkgs.nixlore.dev>
References: <512845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512845#issuecomment-4315381689
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gonna look why the hashes mismatch soon

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512845`
Commit: [`578129075b650fa3eb2fba796b370f96631bf354`](https://github.com/NixOS/nixpkgs/commit/578129075b650fa3eb2fba796b370f96631bf354) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/578129075b650fa3eb2fba796b370f96631bf354..pull/512845/head))
Merge: [`298fa2c685b194be337a7b0275cb5856df32bb1e`](https://github.com/NixOS/nixpkgs/commit/298fa2c685b194be337a7b0275cb5856df32bb1e)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/24849413987

---
### `x86_64-linux`

  :x: 31 packages failed to build:

- adapta-gtk-theme
- bash-preexec
- bats
- crypt4gh (python313Packages.crypt4gh)
- crypt4gh.dist (python313Packages.crypt4gh.dist)
- devmode
- image_optim
- jpeg-archive
- kicad
- kicad-testing
- kicad-unstable
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- last
- locate-dominating-file
- packcc
- parallel
- parallel-full
- parallel-full.doc
- parallel-full.man
- parallel.doc
- parallel.man
- plata-theme
- profile-cleaner
- python314Packages.crypt4gh
- python314Packages.crypt4gh.dist
- scap-security-guide
- serenityos-emoji-font
- wikiman

---
### `aarch64-linux`

  :x: 30 packages failed to build:

- adapta-gtk-theme
- bash-preexec
- bats
- crypt4gh (python313Packages.crypt4gh)
- crypt4gh.dist (python313Packages.crypt4gh.dist)
- devmode
- image_optim
- jpeg-archive
- kicad
- kicad-testing
- kicad-unstable
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- locate-dominating-file
- packcc
- parallel
- parallel-full
- parallel-full.doc
- parallel-full.man
- parallel.doc
- parallel.man
- plata-theme
- profile-cleaner
- python314Packages.crypt4gh
- python314Packages.crypt4gh.dist
- scap-security-guide
- serenityos-emoji-font
- wikiman

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 20 packages failed to build:

- bash-preexec
- bats
- crypt4gh (python313Packages.crypt4gh)
- crypt4gh.dist (python313Packages.crypt4gh.dist)
- devmode
- image_optim
- jpeg-archive
- last
- locate-dominating-file
- packcc
- parallel
- parallel-full
- parallel-full.doc
- parallel-full.man
- parallel.doc
- parallel.man
- profile-cleaner
- python314Packages.crypt4gh
- python314Packages.crypt4gh.dist
- wikiman

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- packcc

  :white_check_mark: 19 packages built:

- bash-preexec
- bats
- crypt4gh (python313Packages.crypt4gh)
- crypt4gh.dist (python313Packages.crypt4gh.dist)
- devmode
- image_optim
- jpeg-archive
- locate-dominating-file
- parallel
- parallel-full
- parallel-full.doc
- parallel-full.man
- parallel.doc
- parallel.man
- profile-cleaner
- python314Packages.crypt4gh
- python314Packages.crypt4gh.dist
- serenityos-emoji-font
- wikiman

---

Error logs: `aarch64-darwin`

packcc
<pre>      (from function `run&#x27; in file /nix/store/zrswvpb9j5pb1fwq79cy2kxwv1h7xz5f-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 13)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-16722-1197572122/source/tests/strings.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/zrswvpb9j5pb1fwq79cy2kxwv1h7xz5f-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 16)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-16722-1197572122/source/tests/strings.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/zrswvpb9j5pb1fwq79cy2kxwv1h7xz5f-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 19)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-16722-1197572122/source/tests/util_eol.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/zrswvpb9j5pb1fwq79cy2kxwv1h7xz5f-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file util_eol.d/test.bats, line 13)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-16722-1197572122/source/tests/util_tab.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/zrswvpb9j5pb1fwq79cy2kxwv1h7xz5f-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file util_tab.d/test.bats, line 13)
ninja: build stopped: subcommand failed.</pre>
