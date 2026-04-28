From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otpclient: 4.2.0 -> 5.1.1; libcotp: 3.1.1 -> 4.1.0
Date: Tue, 28 Apr 2026 19:15:31 +0000
Message-ID: <514497.c4338332990@nixpkgs.nixlore.dev>
In-Reply-To: <514497@nixpkgs.nixlore.dev>
References: <514497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514497#issuecomment-4338332990
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514497`
Commit: [`b57d0a48258ff78c185ab208ab1cae5ddc882d36`](https://github.com/NixOS/nixpkgs/commit/b57d0a48258ff78c185ab208ab1cae5ddc882d36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b57d0a48258ff78c185ab208ab1cae5ddc882d36..pull/514497/head))
Merge: [`0ac228491331bd28c600614f8ee801a572d88d06`](https://github.com/NixOS/nixpkgs/commit/0ac228491331bd28c600614f8ee801a572d88d06)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/25072493972

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libcotp
- otpclient

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libcotp
- otpclient

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- libcotp

---

Error logs: `x86_64-darwin`

libcotp
<pre>

-- Build files have been written to: /nix/build/nix-5410-3052007813/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 30 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/qfi9nl89732pc3ch1ha7lfxxywb76b6l-bash-5.3p9/bin/bash
[ 33%] Building C object CMakeFiles/cotp.dir/src/utils/whmac_gcrypt.c.o
[ 33%] Building C object CMakeFiles/cotp.dir/src/otp.c.o
[ 50%] Building C object CMakeFiles/cotp.dir/src/utils/base32.c.o
[ 66%] Building C object CMakeFiles/cotp.dir/src/utils/secure_zero.c.o
[ 83%] Building C object CMakeFiles/cotp.dir/src/ctx.c.o
[100%] Linking C shared library libcotp.dylib
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/cotp.dir/build.make:165: libcotp.4.0.1.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/cotp.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- libcotp

---

Error logs: `aarch64-darwin`

libcotp
<pre>    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

-- Build files have been written to: /nix/build/nix-33641-624317481/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash
[ 33%] Building C object CMakeFiles/cotp.dir/src/otp.c.o
[ 33%] Building C object CMakeFiles/cotp.dir/src/utils/base32.c.o
[ 50%] Building C object CMakeFiles/cotp.dir/src/utils/whmac_gcrypt.c.o
[ 66%] Building C object CMakeFiles/cotp.dir/src/utils/secure_zero.c.o
[ 83%] Building C object CMakeFiles/cotp.dir/src/ctx.c.o
[100%] Linking C shared library libcotp.dylib
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/cotp.dir/build.make:165: libcotp.4.0.1.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/cotp.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
