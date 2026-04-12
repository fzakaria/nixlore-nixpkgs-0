From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: 2026.01.26-11 -> 2026.05.27-11, devendor dependencies
Date: Sun, 12 Apr 2026 19:58:02 +0000
Message-ID: <505908.c4232630235@nixpkgs.nixlore.dev>
In-Reply-To: <505908@nixpkgs.nixlore.dev>
References: <505908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505908#issuecomment-4232630235
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not patching the shebangs for the `build.sh` script breaks the build for comaps.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505908`
Commit: `56ec6176ea7af7f4d0a85d66beb7c50de8c627ed`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- comaps

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- organicmaps

---

Error logs: `x86_64-linux`

comaps
<pre>tools/unix/refresh-embedded-faq.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
tools/unix/run_tests.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
tools/unix/test_planet.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
tools/unix/translate_categories.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
tools/unix/update_gplay_relnotes.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
tools/unix/version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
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
