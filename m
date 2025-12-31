From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ascii-render: init at 0-unstable-2025-11-18
Date: Wed, 31 Dec 2025 03:25:59 +0000
Message-ID: <463627.c3701343870@nixpkgs.nixlore.dev>
In-Reply-To: <463627@nixpkgs.nixlore.dev>
References: <463627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463627#issuecomment-3701343870
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463627`
Commit: [`b0282baed996e1d07dc5ea315a5606f800d67ecd`](https://github.com/NixOS/nixpkgs/commit/b0282baed996e1d07dc5ea315a5606f800d67ecd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0282baed996e1d07dc5ea315a5606f800d67ecd..pull/463627/head))
Merge: [`16dcede61ef00f4ad2d0d05096b252f5d4dada4b`](https://github.com/NixOS/nixpkgs/commit/16dcede61ef00f4ad2d0d05096b252f5d4dada4b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20611083814

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463627-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s2d19anvca3b51qbckmhxsfky0cmvmc2-c-ascii-render-0-unstable-2025-11-18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463627-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vbsavwjd4dv6vzxk24507kz087j5yg6p-c-ascii-render-0-unstable-2025-11-18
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
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ddxxigbjkpya7bmd403g2djsrfsrx8g9-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash
mkdir -p build/obj
cc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/audio.c -o build/obj/audio.o
cc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/input.c -o build/obj/input.o
cc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/main.c -o build/obj/main.o
src/main.c:140:12: error: use of undeclared identifier &#x27;SIGWINCH&#x27;
  140 |     signal(SIGWINCH, sigwinch_handler);
      |            ^~~~~~~~
1 error generated.
make: *** [Makefile:43: build/obj/main.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- c-ascii-render

---

Error logs: `aarch64-darwin`

c-ascii-render
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash
mkdir -p build/obj
cc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/audio.c -o build/obj/audio.o
cc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/input.c -o build/obj/input.o
cc -Wall -Wextra -Werror -std=c11 -pedantic -I./include -g -O0 -coverage -c src/main.c -o build/obj/main.o
src/main.c:140:12: error: use of undeclared identifier &#x27;SIGWINCH&#x27;
  140 |     signal(SIGWINCH, sigwinch_handler);
      |            ^~~~~~~~
1 error generated.
make: *** [Makefile:43: build/obj/main.o] Error 1</pre>
