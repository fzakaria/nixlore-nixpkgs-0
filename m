From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Tue, 12 Aug 2025 23:42:29 +0000
Message-ID: <432559.c3181510062@nixpkgs.nixlore.dev>
In-Reply-To: <432559@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#issuecomment-3181510062
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432559`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16923488087

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protopedal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- protopedal

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- protopedal

---

Error logs: `x86_64-darwin`

protopedal
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/r3pdl51cs1iy1kqykkyjqh7awm3p435q-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/bash
mkdir -p build
clang++ -c  -o build/util.o src/util.cpp
In file included from src/util.cpp:1:
src/util.h:7:10: fatal error: 'linux/input.h' file not found
    7 | #include <linux/input.h>
      |          ^~~~~~~~~~~~~~~
1 error generated.
make: *** [Makefile:19: build/util.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- protopedal

---

Error logs: `aarch64-darwin`

protopedal
<pre>unpacking source archive /nix/store/r3pdl51cs1iy1kqykkyjqh7awm3p435q-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/bash
mkdir -p build
clang++ -c  -o build/util.o src/util.cpp
In file included from src/util.cpp:1:
src/util.h:7:10: fatal error: 'linux/input.h' file not found
    7 | #include <linux/input.h>
      |          ^~~~~~~~~~~~~~~
1 error generated.
make: *** [Makefile:19: build/util.o] Error 1</pre>
