From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umka-lang: init at 1.5.4
Date: Mon, 03 Nov 2025 05:20:27 +0000
Message-ID: <457910.c3478942355@nixpkgs.nixlore.dev>
In-Reply-To: <457910@nixpkgs.nixlore.dev>
References: <457910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457910#issuecomment-3478942355
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457910`
Commit: [`ed951fc5e123d8fdc26862f9f5b5a6a700785cf0`](https://github.com/NixOS/nixpkgs/commit/ed951fc5e123d8fdc26862f9f5b5a6a700785cf0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed951fc5e123d8fdc26862f9f5b5a6a700785cf0..pull/457910/head))
Merge: [`281d4de42b58b64b1ba3e7c5d8ff023a073c8b18`](https://github.com/NixOS/nixpkgs/commit/281d4de42b58b64b1ba3e7c5d8ff023a073c8b18)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/19024550733

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- umka
- umka.dev
- umka.lib

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- umka
- umka.dev
- umka.lib

---

Error logs: `aarch64-linux`

umka
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/mnixjfhm6xw6maacri3ydz986cridqcv-source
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
build flags: SHELL=/nix/store/kkah9dhf55harqvqpqpk61ggzac5b8mg-bash-5.3p3/bin/bash
CC obj/umka_static.o
gcc: error: unrecognized command-line option &#x27;-malign-double&#x27;
make: *** [Makefile:103: obj/umka_static.o] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- umka
- umka.dev
- umka.lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- umka
- umka.dev
- umka.lib
