From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julec: 0.1.5 -> 0.1.6
Date: Wed, 06 Aug 2025 13:00:42 +0000
Message-ID: <431434.c3160075515@nixpkgs.nixlore.dev>
In-Reply-To: <431434@nixpkgs.nixlore.dev>
References: <431434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431434#issuecomment-3160075515
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431434 --package pkgsCross.aarch64-multiplatform.julec`
Commit: `12ddbf27382d9d15038be510835f01d4ce7400ab`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsCross.aarch64-multiplatform.julec

---

Error logs: `x86_64-linux`

pkgsCross.aarch64-multiplatform.julec
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building julec-bootstrap v0.1.6 for aarch64-linux...
Building julec v0.1.6 for aarch64-linux...
/nix/store/sygk641qg2c6y3cgjz59k9q3ah4bzqcj-stdenv-linux/setup: line 1787: bin/julec-bootstrap: cannot execute: required file not found</pre>
