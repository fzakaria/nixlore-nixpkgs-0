From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wownero: fix build with cmake4
Date: Sun, 12 Oct 2025 21:10:02 +0000
Message-ID: <451350.c3395355737@nixpkgs.nixlore.dev>
In-Reply-To: <451350@nixpkgs.nixlore.dev>
References: <451350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451350#issuecomment-3395355737
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451350`
Commit: [`98b06d67eb499689115327908d37bac3d8bb620f`](https://github.com/NixOS/nixpkgs/commit/98b06d67eb499689115327908d37bac3d8bb620f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98b06d67eb499689115327908d37bac3d8bb620f..pull/451350/head))
Merge: [`eb9e7b4b0d987833e2bb19dacf0eb2c1e661d09d`](https://github.com/NixOS/nixpkgs/commit/eb9e7b4b0d987833e2bb19dacf0eb2c1e661d09d)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18448711689

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- basicswap
- basicswap.dist
- wownero

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wownero

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wownero

---

Error logs: `x86_64-darwin`

wownero
<pre>      |                   ^
4 warnings generated.
[ 67%] Building CXX object src/cryptonote_core/CMakeFiles/obj_cryptonote_core.dir/tx_sanity_check.cpp.o
clang++: warning: argument &#x27;-Ofast&#x27; is deprecated; use &#x27;-O3 -ffast-math&#x27; for the same behavior, or &#x27;-O3&#x27; to enable only conforming optimizations [-Wdeprecated-ofast]
warning: unknown warning option &#x27;-Werror=cast-user-defined&#x27;; did you mean &#x27;-Werror=macro-redefined&#x27;? [-Wunknown-warning-option]
In file included from /nix/build/nix-23285-3647186258/source/src/cryptonote_core/cryptonote_core.cpp:38:
In file included from /nix/build/nix-23285-3647186258/source/src/cryptonote_core/cryptonote_core.h:44:
/nix/build/nix-23285-3647186258/source/src/common/command_line.h:187:8: error: definition with same mangled name &#x27;_ZN12command_line7add_argIbLb0ELb0ELi1EEEvRN5boost15program_options19options_descriptionERKNS_14arg_descriptorIT_XT0_EXT1_EXT2_EEEb&#x27; as another definition
  187 |   void add_arg(boost::program_options::options_description&amp; description, const arg_descriptor&lt;T, required, dependent, NUM_DEPS&gt;&amp; arg, bool unique = true)
      |        ^
/nix/build/nix-23285-3647186258/source/src/common/command_line.h:211:15: note: previous definition is here
  211 |   inline void add_arg(boost::program_options::options_description&amp; description, const arg_descriptor&lt;bool, false&gt;&amp; arg, bool unique)
      |               ^
2 warnings and 1 error generated.
make[2]: *** [src/cryptonote_core/CMakeFiles/obj_cryptonote_core.dir/build.make:93: src/cryptonote_core/CMakeFiles/obj_cryptonote_core.dir/cryptonote_core.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
1 warning generated.
1 warning generated.
make[1]: *** [CMakeFiles/Makefile2:2522: src/cryptonote_core/CMakeFiles/obj_cryptonote_core.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wownero

---

Error logs: `aarch64-darwin`

wownero
<pre>1 warning generated.
[ 66%] Building CXX object src/cryptonote_basic/CMakeFiles/obj_cryptonote_basic.dir/merge_mining.cpp.o
warning: unknown warning option &#x27;-Werror=cast-user-defined&#x27;; did you mean &#x27;-Werror=macro-redefined&#x27;? [-Wunknown-warning-option]
1 warning generated.
[ 66%] Building CXX object src/cryptonote_basic/CMakeFiles/obj_cryptonote_basic.dir/miner.cpp.o
warning: unknown warning option &#x27;-Werror=cast-user-defined&#x27;; did you mean &#x27;-Werror=macro-redefined&#x27;? [-Wunknown-warning-option]
1 warning generated.
1 warning generated.
make[1]: *** [CMakeFiles/Makefile2:2484: src/cryptonote_core/CMakeFiles/obj_cryptonote_core.dir/all] Error 2
In file included from /nix/build/nix-41871-367340787/source/src/cryptonote_basic/miner.cpp:40:
/nix/build/nix-41871-367340787/source/src/common/command_line.h:187:8: error: definition with same mangled name &#x27;_ZN12command_line7add_argIbLb0ELb0ELi1EEEvRN5boost15program_options19options_descriptionERKNS_14arg_descriptorIT_XT0_EXT1_EXT2_EEEb&#x27; as another definition
  187 |   void add_arg(boost::program_options::options_description&amp; description, const arg_descriptor&lt;T, required, dependent, NUM_DEPS&gt;&amp; arg, bool unique = true)
      |        ^
/nix/build/nix-41871-367340787/source/src/common/command_line.h:211:15: note: previous definition is here
  211 |   inline void add_arg(boost::program_options::options_description&amp; description, const arg_descriptor&lt;bool, false&gt;&amp; arg, bool unique)
      |               ^
1 warning and 1 error generated.
make[2]: *** [src/cryptonote_basic/CMakeFiles/obj_cryptonote_basic.dir/build.make:177: src/cryptonote_basic/CMakeFiles/obj_cryptonote_basic.dir/miner.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2409: src/cryptonote_basic/CMakeFiles/obj_cryptonote_basic.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
