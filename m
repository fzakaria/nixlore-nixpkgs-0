From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ascii-render: init at 0-unstable-2025-11-18
Date: Fri, 21 Nov 2025 03:22:37 +0000
Message-ID: <463627.c3561155950@nixpkgs.nixlore.dev>
In-Reply-To: <463627@nixpkgs.nixlore.dev>
References: <463627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463627#issuecomment-3561155950
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463627`
Commit: [`22cad8484672725a82f083feb5f2c75188f15c1b`](https://github.com/NixOS/nixpkgs/commit/22cad8484672725a82f083feb5f2c75188f15c1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22cad8484672725a82f083feb5f2c75188f15c1b..pull/463627/head))
Merge: [`ecab06309a741e442f52d088b00c0a90d4b20580`](https://github.com/NixOS/nixpkgs/commit/ecab06309a741e442f52d088b00c0a90d4b20580)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19558716768

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463627-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6gqq9q5z0ncrd7q702hw9bkpmzic3jc-c-ascii-render-0-unstable-2025-11-18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463627-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/47dcj1zkq680069cn3hasfv9y0kg5gi2-c-ascii-render-0-unstable-2025-11-18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- c-ascii-render

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- c-ascii-render

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- c-ascii-render

---

Error logs: `x86_64-darwin`

c-ascii-render
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ddxxigbjkpya7bmd403g2djsrfsrx8g9-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/8kf8f5bfyfb7j33pzl3whnxdmnqpvm1a-bash-5.3p3/bin/bash
mkdir -p build/obj
gcc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/audio.c -o build/obj/audio.o
/nix/store/8kf8f5bfyfb7j33pzl3whnxdmnqpvm1a-bash-5.3p3/bin/bash: line 1: gcc: command not found
make: *** [Makefile:43: build/obj/audio.o] Error 127</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- c-ascii-render

---

Error logs: `aarch64-darwin`

c-ascii-render
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ddxxigbjkpya7bmd403g2djsrfsrx8g9-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash
mkdir -p build/obj
gcc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/audio.c -o build/obj/audio.o
/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash: line 1: gcc: command not found
make: *** [Makefile:43: build/obj/audio.o] Error 127</pre>
