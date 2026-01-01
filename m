From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ascii-render: init at 0-unstable-2025-11-18
Date: Thu, 01 Jan 2026 02:27:13 +0000
Message-ID: <463627.c3703182375@nixpkgs.nixlore.dev>
In-Reply-To: <463627@nixpkgs.nixlore.dev>
References: <463627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463627#issuecomment-3703182375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463627`
Commit: [`add0aa9006efa2a037265a20b508b52c5255d4aa`](https://github.com/NixOS/nixpkgs/commit/add0aa9006efa2a037265a20b508b52c5255d4aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/add0aa9006efa2a037265a20b508b52c5255d4aa..pull/463627/head))
Merge: [`442c8d4b247d064ad176b52cc8e07f5d099b98a0`](https://github.com/NixOS/nixpkgs/commit/442c8d4b247d064ad176b52cc8e07f5d099b98a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20630985047

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463627-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3v372kb3imz4hyb77hzclg2yvq6nis2-c-ascii-render-0-unstable-2025-11-18
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463627-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/23r7nyxsalnh2jsxajs43mb5zlhiywd4-c-ascii-render-0-unstable-2025-11-18
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- c-ascii-render

---

Error logs: `x86_64-linux`

c-ascii-render
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
mkdir -p build/obj
cc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/audio.c -o build/obj/audio.o
In file included from /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/unistd.h:25,
                 from src/audio.c:2:
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/features.h:422:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wcpp-Werror=cpp8;;]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
cc1: note: unrecognized command-line option &#x27;-Wno-error-D_DARWIN_C_SOURCE&#x27; may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make: *** [Makefile:43: build/obj/audio.o] Error 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- c-ascii-render

---

Error logs: `aarch64-linux`

c-ascii-render
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash
mkdir -p build/obj
cc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/audio.c -o build/obj/audio.o
In file included from /nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/unistd.h:25,
                 from src/audio.c:2:
/nix/store/w5qwv2s934nra3g415gf9n313ml78yhy-glibc-2.40-66-dev/include/features.h:422:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wcpp-Werror=cpp8;;]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
cc1: note: unrecognized command-line option &#x27;-Wno-error-D_DARWIN_C_SOURCE&#x27; may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make: *** [Makefile:43: build/obj/audio.o] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- c-ascii-render

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- c-ascii-render
