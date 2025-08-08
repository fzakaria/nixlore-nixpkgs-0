From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.13.0 -> 0.14.0
Date: Fri, 08 Aug 2025 08:07:36 +0000
Message-ID: <431950.c3166941543@nixpkgs.nixlore.dev>
In-Reply-To: <431950@nixpkgs.nixlore.dev>
References: <431950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431950#issuecomment-3166941543
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431950`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16825261659

---
### `x86_64-linux`

  :x: 1 package failed to build:

- waybar

---

Error logs: `x86_64-linux`

waybar
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/v10q9q97crc4la3zpnwzki5v2f046ax6-source
source root is source
/build/source /build
patching script interpreter paths in .
/build
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/sdi0pvpwc0q1vlszayvq4z5nlz6d1gbf-waybar-default-icon.patch
patching file src/util/gtk_icon.cpp
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/util/gtk_icon.cpp.rej</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- waybar

---

Error logs: `aarch64-linux`

waybar
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/v10q9q97crc4la3zpnwzki5v2f046ax6-source
source root is source
/build/source /build
patching script interpreter paths in .
/build
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/sdi0pvpwc0q1vlszayvq4z5nlz6d1gbf-waybar-default-icon.patch
patching file src/util/gtk_icon.cpp
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/util/gtk_icon.cpp.rej</pre>
