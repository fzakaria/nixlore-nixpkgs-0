From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.midea-local: 6.5.0 -> 6.6.0
Date: Sat, 28 Mar 2026 14:59:14 +0000
Message-ID: <497354.c4148217839@nixpkgs.nixlore.dev>
In-Reply-To: <497354@nixpkgs.nixlore.dev>
References: <497354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497354#issuecomment-4148217839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497354`
Commit: `695c6c32426bfdd3a35b471ee8bf3d6c42872cd1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.midea_ac_lan

  :white_check_mark: 4 packages built:

- python313Packages.midea-local
- python313Packages.midea-local.dist
- python314Packages.midea-local
- python314Packages.midea-local.dist

---

Error logs: `x86_64-linux`

home-assistant-custom-components.midea_ac_lan
<pre>no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/s4g9l3b6vsrcgipa4sjy8x5wg0dpp5pb-python3.14-wuwentao-midea_ac_lan-0.6.10
checking for references to /build/ in /nix/store/s4g9l3b6vsrcgipa4sjy8x5wg0dpp5pb-python3.14-wuwentao-midea_ac_lan-0.6.10...
patching script interpreter paths in /nix/store/s4g9l3b6vsrcgipa4sjy8x5wg0dpp5pb-python3.14-wuwentao-midea_ac_lan-0.6.10
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
Executing manifestCheckPhase
Checking manifests ./custom_components/midea_ac_lan/manifest.json
  - midea-local==6.5.0 not satisfied by version 6.6.0</pre>
