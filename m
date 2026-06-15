From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 14:32:49 +0000
Message-ID: <531744.c4709009916@nixpkgs.nixlore.dev>
In-Reply-To: <531744@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#issuecomment-4709009916
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531744`
Commit: `14643569a079c5f52e97dfba9718aabc1267fa44`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mirth
- vimPlugins.mirth

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- mirth
- vimPlugins.mirth

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- mirth
- vimPlugins.mirth

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- mirth
- vimPlugins.mirth

---

mirth
<pre>structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/26wcd94asnxczhagc6wap1m3s1dy0zax-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash bin/mirth2 bin/mirth3
gcc -std=c99 -Wall -Wextra -Wno-unused-variable -Wno-unused-function -Wno-unused-parameter -Wno-unused-value -Wno-unused-but-set-variable -Wno-missing-braces -Wno-overlength-strings -Wno-sometimes-uninitialized -Wno-infinite-recursion -Werror -pedantic -O1 -fmax-errors=9 -Wno-unused-command-line-argument -o bin/mirth0 bin/mirth0.c
bin/mirth0 src/main.mth -o bin/mirth1-new.c
Compiling src/main.mth
Building.
src/main.mth:3:8: error: std
Fatal error. Stopping early.
??
make: *** [Makefile:134: bin/mirth1-new.c] Error 1</pre>

---

mirth
<pre>structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/26wcd94asnxczhagc6wap1m3s1dy0zax-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/npq7nkdjjq3i17hgkfslx53jdyy36h3n-bash-5.3p9/bin/bash bin/mirth2 bin/mirth3
gcc -std=c99 -Wall -Wextra -Wno-unused-variable -Wno-unused-function -Wno-unused-parameter -Wno-unused-value -Wno-unused-but-set-variable -Wno-missing-braces -Wno-overlength-strings -Wno-sometimes-uninitialized -Wno-infinite-recursion -Werror -pedantic -O1 -fmax-errors=9 -Wno-unused-command-line-argument -o bin/mirth0 bin/mirth0.c
/nix/store/npq7nkdjjq3i17hgkfslx53jdyy36h3n-bash-5.3p9/bin/bash: line 1: gcc: command not found
make: *** [Makefile:113: bin/mirth0] Error 127</pre>

---

mirth
<pre>copying path &#x27;/nix/store/dfdi6q2h9dz6qcz3s66l27lrgd7m1qfk-die-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/821i231dwfddarc4g270ka6pdscpqbng-make-shell-wrapper-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/26wcd94asnxczhagc6wap1m3s1dy0zax-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/bash bin/mirth2 bin/mirth3
gcc -std=c99 -Wall -Wextra -Wno-unused-variable -Wno-unused-function -Wno-unused-parameter -Wno-unused-value -Wno-unused-but-set-variable -Wno-missing-braces -Wno-overlength-strings -Wno-sometimes-uninitialized -Wno-infinite-recursion -Werror -pedantic -O1 -fmax-errors=9 -Wno-unused-command-line-argument -o bin/mirth0 bin/mirth0.c
/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/bash: line 1: gcc: command not found
make: *** [Makefile:113: bin/mirth0] Error 127</pre>
