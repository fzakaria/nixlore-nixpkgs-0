From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: 2026.01.26-11 -> 2026.05.27-11, devendor dependencies
Date: Sun, 31 May 2026 16:49:32 +0000
Message-ID: <505908.c4587398739@nixpkgs.nixlore.dev>
In-Reply-To: <505908@nixpkgs.nixlore.dev>
References: <505908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505908#issuecomment-4587398739
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505908`
Commit: [`be32978058f024f0d5bb329a0e0831ea75992e1f`](https://github.com/NixOS/nixpkgs/commit/be32978058f024f0d5bb329a0e0831ea75992e1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be32978058f024f0d5bb329a0e0831ea75992e1f..pull/505908/head))
Merge: [`ffb8eaef4d59d6f72776f5b8780673da0583a7b7`](https://github.com/NixOS/nixpkgs/commit/ffb8eaef4d59d6f72776f5b8780673da0583a7b7)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26718245621

---
### `x86_64-linux`

  :x: 1 package failed to build:

- comaps

  :white_check_mark: 1 package built:

- organicmaps

---

comaps
<pre>tools/unix/refresh-embedded-faq.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/sh&quot;
tools/unix/run_tests.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash&quot;
tools/unix/test_planet.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash&quot;
tools/unix/translate_categories.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash&quot;
tools/unix/update_gplay_relnotes.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash&quot;
tools/unix/version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Updating Autotools / GNU config script to a newer upstream version: ./3party/icu/icu/icu4c/source/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./3party/icu/icu/icu4c/source/config.guess
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Configuring the repository for development...
Checking submodules...
Bootstrapping the boost C++ library...
./bootstrap.sh: line 195: ./tools/build/src/engine/build.sh: not found
Building B2 engine..
./bootstrap.sh: line 229: ./tools/build/src/engine/build.sh: not found

Failed to build B2 build engine</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- comaps

  :white_check_mark: 1 package built:

- organicmaps

---

comaps
<pre>tools/unix/refresh-embedded-faq.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/sh&quot;
tools/unix/run_tests.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash&quot;
tools/unix/test_planet.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash&quot;
tools/unix/translate_categories.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash&quot;
tools/unix/update_gplay_relnotes.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash&quot;
tools/unix/version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Updating Autotools / GNU config script to a newer upstream version: ./3party/icu/icu/icu4c/source/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./3party/icu/icu/icu4c/source/config.guess
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Configuring the repository for development...
Checking submodules...
Bootstrapping the boost C++ library...
./bootstrap.sh: line 195: ./tools/build/src/engine/build.sh: not found
Building B2 engine..
./bootstrap.sh: line 229: ./tools/build/src/engine/build.sh: not found

Failed to build B2 build engine</pre>
