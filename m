From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20260422 -> 20260522
Date: Wed, 24 Jun 2026 16:22:55 +0000
Message-ID: <534951.c4791435083@nixpkgs.nixlore.dev>
In-Reply-To: <534951@nixpkgs.nixlore.dev>
References: <534951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534951#issuecomment-4791435083
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534951`
Commit: [`698ced92eceb5d349aafdea79248b8a8d6e011ee`](https://github.com/NixOS/nixpkgs/commit/698ced92eceb5d349aafdea79248b8a8d6e011ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/698ced92eceb5d349aafdea79248b8a8d6e011ee..pull/534951/head))
Merge: [`162d962b6f86394f7c8e224756604abc41143519`](https://github.com/NixOS/nixpkgs/commit/162d962b6f86394f7c8e224756604abc41143519)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/28102723309

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- adapta-gtk-theme
- bash-preexec
- bats
- crypt4gh (python313Packages.crypt4gh)
- devmode
- image_optim
- jpeg-archive
- kicad
- kicad-testing
- kicad-unstable
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- last
- locate-dominating-file
- packcc
- parallel
- parallel-full
- plata-theme
- profile-cleaner
- python314Packages.crypt4gh
- scap-security-guide
- serenityos-emoji-font
- wikiman

---
### `aarch64-linux`

  :white_check_mark: 23 packages built:

- adapta-gtk-theme
- bash-preexec
- bats
- crypt4gh (python313Packages.crypt4gh)
- devmode
- image_optim
- jpeg-archive
- kicad
- kicad-testing
- kicad-unstable
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- locate-dominating-file
- packcc
- parallel
- parallel-full
- plata-theme
- profile-cleaner
- python314Packages.crypt4gh
- scap-security-guide
- serenityos-emoji-font
- wikiman

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- packcc

  :white_check_mark: 13 packages built:

- bash-preexec
- bats
- crypt4gh (python313Packages.crypt4gh)
- devmode
- image_optim
- jpeg-archive
- last
- locate-dominating-file
- parallel
- parallel-full
- profile-cleaner
- python314Packages.crypt4gh
- wikiman

---

packcc
<pre>      (from function `run&#x27; in file /nix/store/zl3cq0avgggm8av0hia2war4ldg8jihz-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 13)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-9242-3247306073/source/tests/strings.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/zl3cq0avgggm8av0hia2war4ldg8jihz-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 16)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-9242-3247306073/source/tests/strings.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/zl3cq0avgggm8av0hia2war4ldg8jihz-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 19)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-9242-3247306073/source/tests/util_eol.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/zl3cq0avgggm8av0hia2war4ldg8jihz-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file util_eol.d/test.bats, line 13)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-9242-3247306073/source/tests/util_tab.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/zl3cq0avgggm8av0hia2war4ldg8jihz-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file util_tab.d/test.bats, line 13)
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- packcc

  :white_check_mark: 14 packages built:

- bash-preexec
- bats
- crypt4gh (python313Packages.crypt4gh)
- devmode
- image_optim
- jpeg-archive
- last
- locate-dominating-file
- parallel
- parallel-full
- profile-cleaner
- python314Packages.crypt4gh
- serenityos-emoji-font
- wikiman

---

packcc
<pre>      (from function `run&#x27; in file /nix/store/9igi2lqxzaa7mc4m80frxq2pi2akr230-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 13)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-9333-675743815/source/tests/strings.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/9igi2lqxzaa7mc4m80frxq2pi2akr230-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 16)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-9333-675743815/source/tests/strings.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/9igi2lqxzaa7mc4m80frxq2pi2akr230-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file strings.d/test.bats, line 19)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-9333-675743815/source/tests/util_eol.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/9igi2lqxzaa7mc4m80frxq2pi2akr230-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file util_eol.d/test.bats, line 13)
BW01: `run`&#x27;s command `timeout 5s /nix/build/nix-9333-675743815/source/tests/util_tab.d/parser` exited with code 127, indicating &#x27;Command not found&#x27;. Use run&#x27;s return code checks, e.g. `run -127`, to fix this message.
      (from function `run&#x27; in file /nix/store/9igi2lqxzaa7mc4m80frxq2pi2akr230-bats-1.12.0/lib/bats-core/test_functions.bash, line 418,
       from function `run_for_input&#x27; in file utils.sh, line 16,
       in test file util_tab.d/test.bats, line 13)
ninja: build stopped: subcommand failed.</pre>
