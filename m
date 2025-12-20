From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgn-extract: init at 25-01
Date: Sat, 20 Dec 2025 22:50:34 +0000
Message-ID: <472820.c3678183004@nixpkgs.nixlore.dev>
In-Reply-To: <472820@nixpkgs.nixlore.dev>
References: <472820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472820#issuecomment-3678183004
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472820`
Commit: [`13408defdaa55543a1225d60ac7a74158cecc424`](https://github.com/NixOS/nixpkgs/commit/13408defdaa55543a1225d60ac7a74158cecc424) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13408defdaa55543a1225d60ac7a74158cecc424..pull/472820/head))
Merge: [`478de0ded4e2389099768328bda1dac07d534184`](https://github.com/NixOS/nixpkgs/commit/478de0ded4e2389099768328bda1dac07d534184)

Logs: https://github.com/daniel-fahey/nixpkgs-review-gha/actions/runs/20401074138

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pgn-extract

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pgn-extract

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pgn-extract

---

Error logs: `x86_64-darwin`

pgn-extract
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yhclbh590r1v7n1hi40ff3hhaifv8cd2-source
source root is source/pgn-extract
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/lbkni2ik42yc5hic017z8r6h5gn1gy04-bash-5.3p3/bin/bash
gcc -c -pedantic -Wall -Wshadow -Wformat -Wpointer-arith -Wstrict-prototypes -Wmissing-prototypes -Wwrite-strings -Wsign-compare -Wimplicit-function-declaration -g -I/usr/local/lib/ansi-include -std=c99  -O3 grammar.c
/nix/store/lbkni2ik42yc5hic017z8r6h5gn1gy04-bash-5.3p3/bin/bash: line 1: gcc: command not found
make: *** [Makefile:92: grammar.o] Error 127</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pgn-extract

---

Error logs: `aarch64-darwin`

pgn-extract
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yhclbh590r1v7n1hi40ff3hhaifv8cd2-source
source root is source/pgn-extract
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash
gcc -c -pedantic -Wall -Wshadow -Wformat -Wpointer-arith -Wstrict-prototypes -Wmissing-prototypes -Wwrite-strings -Wsign-compare -Wimplicit-function-declaration -g -I/usr/local/lib/ansi-include -std=c99  -O3 grammar.c
/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash: line 1: gcc: command not found
make: *** [Makefile:92: grammar.o] Error 127</pre>
