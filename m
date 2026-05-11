From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 19:17:15 +0000
Message-ID: <514876.c4424070805@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#issuecomment-4424070805
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514876`
Commit: [`8bc825090564ac4df80507b5bf623856725a47ac`](https://github.com/NixOS/nixpkgs/commit/8bc825090564ac4df80507b5bf623856725a47ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bc825090564ac4df80507b5bf623856725a47ac..pull/514876/head))
Merge: [`4baf49929108a878cbfccb954e3fe9bfc053630f`](https://github.com/NixOS/nixpkgs/commit/4baf49929108a878cbfccb954e3fe9bfc053630f)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/25690773343

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- cohomcalg
- frobby
- macaulay2
- mathic
- mathicgb
- memtailor
- topcom

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- cohomcalg
- frobby
- macaulay2
- mathic
- mathicgb
- memtailor
- topcom

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cohomcalg

  :white_check_mark: 5 packages built:

- frobby
- mathic
- mathicgb
- memtailor
- topcom

---

Error logs: `x86_64-darwin`

cohomcalg
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/haajxcpalv3733b4jwx3mxhq4acdixaa-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/qfi9nl89732pc3ch1ha7lfxxywb76b6l-bash-5.3p9/bin/bash
g++ -Isource -Isource/polylib_mod -DPOLYLIB_BITS=64   -c source/iohandler.cpp -o build/iohandler.o
/nix/store/qfi9nl89732pc3ch1ha7lfxxywb76b6l-bash-5.3p9/bin/bash: line 1: g++: command not found
make: *** [Makefile:65: build/iohandler.o] Error 127
make: *** Waiting for unfinished jobs....</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cohomcalg

  :white_check_mark: 5 packages built:

- frobby
- mathic
- mathicgb
- memtailor
- topcom

---

Error logs: `aarch64-darwin`

cohomcalg
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/haajxcpalv3733b4jwx3mxhq4acdixaa-source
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
build flags: -j3 SHELL=/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash
g++ -Isource -Isource/polylib_mod -DPOLYLIB_BITS=64   -c source/iohandler.cpp -o build/iohandler.o
/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash: line 1: g++: command not found
make: *** [Makefile:65: build/iohandler.o] Error 127
make: *** Waiting for unfinished jobs....</pre>
