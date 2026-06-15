From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 18:33:48 +0000
Message-ID: <531744.c4711133976@nixpkgs.nixlore.dev>
In-Reply-To: <531744@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#issuecomment-4711133976
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531744`
Commit: `1729f938ed966d94a063caca6554ae5fe2c95825`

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

  :white_check_mark: 2 packages built:

- mirth
- vimPlugins.mirth

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- mirth
- vimPlugins.mirth

---

mirth
<pre>unpacking source archive /nix/store/26wcd94asnxczhagc6wap1m3s1dy0zax-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash bin/mirth2 bin/mirth3
cc -std=c99 -Wall -Wextra -Wno-unused-variable -Wno-unused-function -Wno-unused-parameter -Wno-unused-value -Wno-unused-but-set-variable -Wno-missing-braces -Wno-overlength-strings -Wno-sometimes-uninitialized -Wno-infinite-recursion -Werror -pedantic -O1 -fmax-errors=9 -Wno-unused-command-line-argument -o bin/mirth0 bin/mirth0.c
bin/mirth0 src/main.mth -o bin/mirth1-new.c
Compiling src/main.mth
Building.
src/main.mth:3:8: error: std
Fatal error. Stopping early.
??
make: *** [Makefile:132: bin/mirth1-new.c] Error 1</pre>
