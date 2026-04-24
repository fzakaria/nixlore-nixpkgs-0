From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20260322 -> 20260422
Date: Fri, 24 Apr 2026 23:19:12 +0000
Message-ID: <512845.c4316976787@nixpkgs.nixlore.dev>
In-Reply-To: <512845@nixpkgs.nixlore.dev>
References: <512845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512845#issuecomment-4316976787
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512845`
Commit: [`3c2ecc0e87dd1786bb7c48b71b4f26253826e21a`](https://github.com/NixOS/nixpkgs/commit/3c2ecc0e87dd1786bb7c48b71b4f26253826e21a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c2ecc0e87dd1786bb7c48b71b4f26253826e21a..pull/512845/head))
Merge: [`1aa43aee254a73ec72291c5def8c9200be09a5e6`](https://github.com/NixOS/nixpkgs/commit/1aa43aee254a73ec72291c5def8c9200be09a5e6)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/24910992647

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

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

  :white_check_mark: 30 packages built:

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
- last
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
- wikiman

---

Error logs: `x86_64-darwin`

packcc
<pre>      (from function `run&#x27; in file /nix/store/jkwbbzz0wi8jnaskpg901xfkndmjqqgq-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 13)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-25720-730980347/source/tests/strings.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/jkwbbzz0wi8jnaskpg901xfkndmjqqgq-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 16)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-25720-730980347/source/tests/strings.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/jkwbbzz0wi8jnaskpg901xfkndmjqqgq-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 19)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-25720-730980347/source/tests/util_eol.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/jkwbbzz0wi8jnaskpg901xfkndmjqqgq-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file util_eol.d/test.bats, line 13)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-25720-730980347/source/tests/util_tab.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/jkwbbzz0wi8jnaskpg901xfkndmjqqgq-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file util_tab.d/test.bats, line 13)
ninja: build stopped: subcommand failed.</pre>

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
<pre>      (from function `run&#x27; in file /nix/store/yb357m5s3r7k703sjswwml6000k8xcyn-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 13)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-13067-2899294430/source/tests/strings.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/yb357m5s3r7k703sjswwml6000k8xcyn-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 16)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-13067-2899294430/source/tests/strings.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/yb357m5s3r7k703sjswwml6000k8xcyn-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 19)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-13067-2899294430/source/tests/util_eol.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/yb357m5s3r7k703sjswwml6000k8xcyn-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file util_eol.d/test.bats, line 13)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-13067-2899294430/source/tests/util_tab.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/yb357m5s3r7k703sjswwml6000k8xcyn-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file util_tab.d/test.bats, line 13)
ninja: build stopped: subcommand failed.</pre>
