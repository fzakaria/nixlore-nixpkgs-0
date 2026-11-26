From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: allow using dotnet from environment
Date: Thu, 26 Nov 2026 16:39:36 +0000
Message-ID: <563053.c7197932759@nixpkgs.nixlore.dev>
In-Reply-To: <563053@nixpkgs.nixlore.dev>
References: <563053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563053#issuecomment-7197932759
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 563053 --tests`
Commit: [`fb7ba009b9dbd44ec404c263207c0a4a63d2a6f7`](https://github.com/NixOS/nixpkgs/commit/fb7ba009b9dbd44ec404c263207c0a4a63d2a6f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb7ba009b9dbd44ec404c263207c0a4a63d2a6f7..pull/563053/head))
Merge: [`9deed85c2a936c5cadc7a0b8e48bb0c33f18e264`](https://github.com/NixOS/nixpkgs/commit/9deed85c2a936c5cadc7a0b8e48bb0c33f18e264)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/45858247383/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls

  :white_check_mark: 55 tests built:

- godot-mono.tests.sdk-override.export-bin-runs (godotPackages.godot-mono.tests.sdk-override.export-bin-runs, godotPackages_4.godot-mono.tests.sdk-override.export-bin-runs, godotPackages_4_7.godot-mono.tests.sdk-override.export-bin-runs, godot_4-mono.tests.sdk-override.export-bin-runs, godot_4_7-mono.tests.sdk-override.export-bin-runs)
- godot-mono.tests.sdk-override.export-runs (godotPackages.godot-mono.tests.sdk-override.export-runs, godotPackages_4.godot-mono.tests.sdk-override.export-runs, godotPackages_4_7.godot-mono.tests.sdk-override.export-runs, godot_4-mono.tests.sdk-override.export-runs, godot_4_7-mono.tests.sdk-override.export-runs)
- godot-mono.tests.sdk-override.version (godotPackages.godot-mono.tests.sdk-override.version, godotPackages_4.godot-mono.tests.sdk-override.version, godotPackages_4_7.godot-mono.tests.sdk-override.version, godot_4-mono.tests.sdk-override.version, godot_4_7-mono.tests.sdk-override.version)
- godot-mono.tests.unwrapped.export-bin-runs (godotPackages.godot-mono.tests.unwrapped.export-bin-runs, godotPackages_4.godot-mono.tests.unwrapped.export-bin-runs, godotPackages_4_7.godot-mono.tests.unwrapped.export-bin-runs, godot_4-mono.tests.unwrapped.export-bin-runs, godot_4_7-mono.tests.unwrapped.export-bin-runs)
- godot-mono.tests.unwrapped.export-runs (godotPackages.godot-mono.tests.unwrapped.export-runs, godotPackages_4.godot-mono.tests.unwrapped.export-runs, godotPackages_4_7.godot-mono.tests.unwrapped.export-runs, godot_4-mono.tests.unwrapped.export-runs, godot_4_7-mono.tests.unwrapped.export-runs)
- godot-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godot_4-mono.tests.unwrapped.sdk-override.export-bin-runs, godot_4_7-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot-mono.tests.unwrapped.sdk-override.export-runs (godotPackages.godot-mono.tests.unwrapped.sdk-override.export-runs, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.export-runs, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.export-runs, godot_4-mono.tests.unwrapped.sdk-override.export-runs, godot_4_7-mono.tests.unwrapped.sdk-override.export-runs)
- godot-mono.tests.unwrapped.version (godot-mono.tests.unwrapped.sdk-override.version, godotPackages.godot-mono.tests.unwrapped.sdk-override.version, godotPackages.godot-mono.tests.unwrapped.version, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.version, godotPackages_4.godot-mono.tests.unwrapped.version, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.version, godotPackages_4_7.godot-mono.tests.unwrapped.version, godot_4-mono.tests.unwrapped.sdk-override.version, godot_4-mono.tests.unwrapped.version, godot_4_7-mono.tests.unwrapped.sdk-override.version, godot_4_7-mono.tests.unwrapped.version)
- godot-mono.tests.version (godotPackages.godot-mono.tests.version, godotPackages_4.godot-mono.tests.version, godotPackages_4_7.godot-mono.tests.version, godot_4-mono.tests.version, godot_4_7-mono.tests.version)
- godot-mono.tests.export-bin-runs (godot_4-mono.tests.export-bin-runs)
- godot-mono.tests.export-runs (godot_4-mono.tests.export-runs)
- godot_4_3-mono.tests.export-bin-runs (godotPackages_4_3.godot-mono.tests.export-bin-runs)
- godot_4_3-mono.tests.export-runs (godotPackages_4_3.godot-mono.tests.export-runs)
- godot_4_3-mono.tests.sdk-override.export-bin-runs (godotPackages_4_3.godot-mono.tests.sdk-override.export-bin-runs)
- godot_4_3-mono.tests.sdk-override.export-runs (godotPackages_4_3.godot-mono.tests.sdk-override.export-runs)
- godot_4_3-mono.tests.sdk-override.version (godotPackages_4_3.godot-mono.tests.sdk-override.version)
- godot_4_3-mono.tests.unwrapped.export-bin-runs (godotPackages_4_3.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_3-mono.tests.unwrapped.export-runs (godotPackages_4_3.godot-mono.tests.unwrapped.export-runs)
- godot_4_3-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_3.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_3-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_3.godot-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_3-mono.tests.unwrapped.version (godot_4_3-mono.tests.unwrapped.sdk-override.version)
- godot_4_3-mono.tests.version (godotPackages_4_3.godot-mono.tests.version)
- godot_4_4-mono.tests.export-bin-runs (godotPackages_4_4.godot-mono.tests.export-bin-runs)
- godot_4_4-mono.tests.export-runs (godotPackages_4_4.godot-mono.tests.export-runs)
- godot_4_4-mono.tests.sdk-override.export-bin-runs (godotPackages_4_4.godot-mono.tests.sdk-override.export-bin-runs)
- godot_4_4-mono.tests.sdk-override.export-runs (godotPackages_4_4.godot-mono.tests.sdk-override.export-runs)
- godot_4_4-mono.tests.sdk-override.version (godotPackages_4_4.godot-mono.tests.sdk-override.version)
- godot_4_4-mono.tests.unwrapped.export-bin-runs (godotPackages_4_4.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_4-mono.tests.unwrapped.export-runs (godotPackages_4_4.godot-mono.tests.unwrapped.export-runs)
- godot_4_4-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_4.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_4-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_4.godot-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_4-mono.tests.unwrapped.version (godot_4_4-mono.tests.unwrapped.sdk-override.version)
- godot_4_4-mono.tests.version (godotPackages_4_4.godot-mono.tests.version)
- godot_4_5-mono.tests.export-bin-runs (godotPackages_4_5.godot-mono.tests.export-bin-runs)
- godot_4_5-mono.tests.export-runs (godotPackages_4_5.godot-mono.tests.export-runs)
- godot_4_5-mono.tests.sdk-override.export-bin-runs (godotPackages_4_5.godot-mono.tests.sdk-override.export-bin-runs)
- godot_4_5-mono.tests.sdk-override.export-runs (godotPackages_4_5.godot-mono.tests.sdk-override.export-runs)
- godot_4_5-mono.tests.sdk-override.version (godotPackages_4_5.godot-mono.tests.sdk-override.version)
- godot_4_5-mono.tests.unwrapped.export-bin-runs (godotPackages_4_5.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_5-mono.tests.unwrapped.export-runs (godotPackages_4_5.godot-mono.tests.unwrapped.export-runs)
- godot_4_5-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_5.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_5-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_5.godot-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_5-mono.tests.unwrapped.version (godot_4_5-mono.tests.unwrapped.sdk-override.version)
- godot_4_5-mono.tests.version (godotPackages_4_5.godot-mono.tests.version)
- godot_4_6-mono.tests.export-bin-runs (godotPackages_4_6.godot-mono.tests.export-bin-runs)
- godot_4_6-mono.tests.export-runs (godotPackages_4_6.godot-mono.tests.export-runs)
- godot_4_6-mono.tests.sdk-override.export-bin-runs (godotPackages_4_6.godot-mono.tests.sdk-override.export-bin-runs)
- godot_4_6-mono.tests.sdk-override.export-runs (godotPackages_4_6.godot-mono.tests.sdk-override.export-runs)
- godot_4_6-mono.tests.sdk-override.version (godotPackages_4_6.godot-mono.tests.sdk-override.version)
- godot_4_6-mono.tests.unwrapped.export-bin-runs (godotPackages_4_6.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_6-mono.tests.unwrapped.export-runs (godotPackages_4_6.godot-mono.tests.unwrapped.export-runs)
- godot_4_6-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_6.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_6-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_6.godot-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_6-mono.tests.unwrapped.version (godot_4_6-mono.tests.unwrapped.sdk-override.version)
- godot_4_6-mono.tests.version (godotPackages_4_6.godot-mono.tests.version)

  :white_check_mark: 6 packages built:

- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls

  :white_check_mark: 55 tests built:

- godot-mono.tests.sdk-override.export-bin-runs (godotPackages.godot-mono.tests.sdk-override.export-bin-runs, godotPackages_4.godot-mono.tests.sdk-override.export-bin-runs, godotPackages_4_7.godot-mono.tests.sdk-override.export-bin-runs, godot_4-mono.tests.sdk-override.export-bin-runs, godot_4_7-mono.tests.sdk-override.export-bin-runs)
- godot-mono.tests.sdk-override.export-runs (godotPackages.godot-mono.tests.sdk-override.export-runs, godotPackages_4.godot-mono.tests.sdk-override.export-runs, godotPackages_4_7.godot-mono.tests.sdk-override.export-runs, godot_4-mono.tests.sdk-override.export-runs, godot_4_7-mono.tests.sdk-override.export-runs)
- godot-mono.tests.sdk-override.version (godotPackages.godot-mono.tests.sdk-override.version, godotPackages_4.godot-mono.tests.sdk-override.version, godotPackages_4_7.godot-mono.tests.sdk-override.version, godot_4-mono.tests.sdk-override.version, godot_4_7-mono.tests.sdk-override.version)
- godot-mono.tests.unwrapped.export-bin-runs (godotPackages.godot-mono.tests.unwrapped.export-bin-runs, godotPackages_4.godot-mono.tests.unwrapped.export-bin-runs, godotPackages_4_7.godot-mono.tests.unwrapped.export-bin-runs, godot_4-mono.tests.unwrapped.export-bin-runs, godot_4_7-mono.tests.unwrapped.export-bin-runs)
- godot-mono.tests.unwrapped.export-runs (godotPackages.godot-mono.tests.unwrapped.export-runs, godotPackages_4.godot-mono.tests.unwrapped.export-runs, godotPackages_4_7.godot-mono.tests.unwrapped.export-runs, godot_4-mono.tests.unwrapped.export-runs, godot_4_7-mono.tests.unwrapped.export-runs)
- godot-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godot_4-mono.tests.unwrapped.sdk-override.export-bin-runs, godot_4_7-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot-mono.tests.unwrapped.sdk-override.export-runs (godotPackages.godot-mono.tests.unwrapped.sdk-override.export-runs, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.export-runs, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.export-runs, godot_4-mono.tests.unwrapped.sdk-override.export-runs, godot_4_7-mono.tests.unwrapped.sdk-override.export-runs)
- godot-mono.tests.unwrapped.version (godot-mono.tests.unwrapped.sdk-override.version, godotPackages.godot-mono.tests.unwrapped.sdk-override.version, godotPackages.godot-mono.tests.unwrapped.version, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.version, godotPackages_4.godot-mono.tests.unwrapped.version, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.version, godotPackages_4_7.godot-mono.tests.unwrapped.version, godot_4-mono.tests.unwrapped.sdk-override.version, godot_4-mono.tests.unwrapped.version, godot_4_7-mono.tests.unwrapped.sdk-override.version, godot_4_7-mono.tests.unwrapped.version)
- godot-mono.tests.version (godotPackages.godot-mono.tests.version, godotPackages_4.godot-mono.tests.version, godotPackages_4_7.godot-mono.tests.version, godot_4-mono.tests.version, godot_4_7-mono.tests.version)
- godot-mono.tests.export-bin-runs (godot_4-mono.tests.export-bin-runs)
- godot-mono.tests.export-runs (godot_4-mono.tests.export-runs)
- godot_4_3-mono.tests.export-bin-runs (godotPackages_4_3.godot-mono.tests.export-bin-runs)
- godot_4_3-mono.tests.export-runs (godotPackages_4_3.godot-mono.tests.export-runs)
- godot_4_3-mono.tests.sdk-override.export-bin-runs (godotPackages_4_3.godot-mono.tests.sdk-override.export-bin-runs)
- godot_4_3-mono.tests.sdk-override.export-runs (godotPackages_4_3.godot-mono.tests.sdk-override.export-runs)
- godot_4_3-mono.tests.sdk-override.version (godotPackages_4_3.godot-mono.tests.sdk-override.version)
- godot_4_3-mono.tests.unwrapped.export-bin-runs (godotPackages_4_3.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_3-mono.tests.unwrapped.export-runs (godotPackages_4_3.godot-mono.tests.unwrapped.export-runs)
- godot_4_3-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_3.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_3-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_3.godot-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_3-mono.tests.unwrapped.version (godot_4_3-mono.tests.unwrapped.sdk-override.version)
- godot_4_3-mono.tests.version (godotPackages_4_3.godot-mono.tests.version)
- godot_4_4-mono.tests.export-bin-runs (godotPackages_4_4.godot-mono.tests.export-bin-runs)
- godot_4_4-mono.tests.export-runs (godotPackages_4_4.godot-mono.tests.export-runs)
- godot_4_4-mono.tests.sdk-override.export-bin-runs (godotPackages_4_4.godot-mono.tests.sdk-override.export-bin-runs)
- godot_4_4-mono.tests.sdk-override.export-runs (godotPackages_4_4.godot-mono.tests.sdk-override.export-runs)
- godot_4_4-mono.tests.sdk-override.version (godotPackages_4_4.godot-mono.tests.sdk-override.version)
- godot_4_4-mono.tests.unwrapped.export-bin-runs (godotPackages_4_4.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_4-mono.tests.unwrapped.export-runs (godotPackages_4_4.godot-mono.tests.unwrapped.export-runs)
- godot_4_4-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_4.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_4-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_4.godot-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_4-mono.tests.unwrapped.version (godot_4_4-mono.tests.unwrapped.sdk-override.version)
- godot_4_4-mono.tests.version (godotPackages_4_4.godot-mono.tests.version)
- godot_4_5-mono.tests.export-bin-runs (godotPackages_4_5.godot-mono.tests.export-bin-runs)
- godot_4_5-mono.tests.export-runs (godotPackages_4_5.godot-mono.tests.export-runs)
- godot_4_5-mono.tests.sdk-override.export-bin-runs (godotPackages_4_5.godot-mono.tests.sdk-override.export-bin-runs)
- godot_4_5-mono.tests.sdk-override.export-runs (godotPackages_4_5.godot-mono.tests.sdk-override.export-runs)
- godot_4_5-mono.tests.sdk-override.version (godotPackages_4_5.godot-mono.tests.sdk-override.version)
- godot_4_5-mono.tests.unwrapped.export-bin-runs (godotPackages_4_5.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_5-mono.tests.unwrapped.export-runs (godotPackages_4_5.godot-mono.tests.unwrapped.export-runs)
- godot_4_5-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_5.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_5-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_5.godot-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_5-mono.tests.unwrapped.version (godot_4_5-mono.tests.unwrapped.sdk-override.version)
- godot_4_5-mono.tests.version (godotPackages_4_5.godot-mono.tests.version)
- godot_4_6-mono.tests.export-bin-runs (godotPackages_4_6.godot-mono.tests.export-bin-runs)
- godot_4_6-mono.tests.export-runs (godotPackages_4_6.godot-mono.tests.export-runs)
- godot_4_6-mono.tests.sdk-override.export-bin-runs (godotPackages_4_6.godot-mono.tests.sdk-override.export-bin-runs)
- godot_4_6-mono.tests.sdk-override.export-runs (godotPackages_4_6.godot-mono.tests.sdk-override.export-runs)
- godot_4_6-mono.tests.sdk-override.version (godotPackages_4_6.godot-mono.tests.sdk-override.version)
- godot_4_6-mono.tests.unwrapped.export-bin-runs (godotPackages_4_6.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_6-mono.tests.unwrapped.export-runs (godotPackages_4_6.godot-mono.tests.unwrapped.export-runs)
- godot_4_6-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_6.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_6-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_6.godot-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_6-mono.tests.unwrapped.version (godot_4_6-mono.tests.unwrapped.sdk-override.version)
- godot_4_6-mono.tests.version (godotPackages_4_6.godot-mono.tests.version)

  :white_check_mark: 6 packages built:

- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 25 packages failed to build:

- godot-mono.tests.export-bin-runs (godotPackages.godot-mono.tests.export-bin-runs, godotPackages_4.godot-mono.tests.export-bin-runs, godotPackages_4_7.godot-mono.tests.export-bin-runs, godot_4-mono.tests.export-bin-runs, godot_4_7-mono.tests.export-bin-runs)
- godot-mono.tests.export-runs (godotPackages.godot-mono.tests.export-runs, godotPackages_4.godot-mono.tests.export-runs, godotPackages_4_7.godot-mono.tests.export-runs, godot_4-mono.tests.export-runs, godot_4_7-mono.tests.export-runs)
- godot-mono.tests.sdk-override.export-bin-runs (godotPackages.godot-mono.tests.sdk-override.export-bin-runs, godotPackages_4.godot-mono.tests.sdk-override.export-bin-runs, godotPackages_4_7.godot-mono.tests.sdk-override.export-bin-runs, godot_4-mono.tests.sdk-override.export-bin-runs, godot_4_7-mono.tests.sdk-override.export-bin-runs)
- godot-mono.tests.sdk-override.export-runs (godotPackages.godot-mono.tests.sdk-override.export-runs, godotPackages_4.godot-mono.tests.sdk-override.export-runs, godotPackages_4_7.godot-mono.tests.sdk-override.export-runs, godot_4-mono.tests.sdk-override.export-runs, godot_4_7-mono.tests.sdk-override.export-runs)
- godot-mono.tests.unwrapped.export-bin-runs (godotPackages.godot-mono.tests.unwrapped.export-bin-runs, godotPackages_4.godot-mono.tests.unwrapped.export-bin-runs, godotPackages_4_7.godot-mono.tests.unwrapped.export-bin-runs, godot_4-mono.tests.unwrapped.export-bin-runs, godot_4_7-mono.tests.unwrapped.export-bin-runs)
- godot-mono.tests.unwrapped.export-runs (godotPackages.godot-mono.tests.unwrapped.export-runs, godotPackages_4.godot-mono.tests.unwrapped.export-runs, godotPackages_4_7.godot-mono.tests.unwrapped.export-runs, godot_4-mono.tests.unwrapped.export-runs, godot_4_7-mono.tests.unwrapped.export-runs)
- godot-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.export-bin-runs, godot_4-mono.tests.unwrapped.sdk-override.export-bin-runs, godot_4_7-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot-mono.tests.unwrapped.sdk-override.export-runs (godotPackages.godot-mono.tests.unwrapped.sdk-override.export-runs, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.export-runs, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.export-runs, godot_4-mono.tests.unwrapped.sdk-override.export-runs, godot_4_7-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_5-mono.tests.export-bin-runs (godotPackages_4_5.godot-mono.tests.export-bin-runs)
- godot_4_5-mono.tests.export-runs (godotPackages_4_5.godot-mono.tests.export-runs)
- godot_4_5-mono.tests.sdk-override.export-bin-runs (godotPackages_4_5.godot-mono.tests.sdk-override.export-bin-runs)
- godot_4_5-mono.tests.sdk-override.export-runs (godotPackages_4_5.godot-mono.tests.sdk-override.export-runs)
- godot_4_5-mono.tests.unwrapped.export-bin-runs (godotPackages_4_5.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_5-mono.tests.unwrapped.export-runs (godotPackages_4_5.godot-mono.tests.unwrapped.export-runs)
- godot_4_5-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_5.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_5-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_5.godot-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_6-mono.tests.export-bin-runs (godotPackages_4_6.godot-mono.tests.export-bin-runs)
- godot_4_6-mono.tests.export-runs (godotPackages_4_6.godot-mono.tests.export-runs)
- godot_4_6-mono.tests.sdk-override.export-bin-runs (godotPackages_4_6.godot-mono.tests.sdk-override.export-bin-runs)
- godot_4_6-mono.tests.sdk-override.export-runs (godotPackages_4_6.godot-mono.tests.sdk-override.export-runs)
- godot_4_6-mono.tests.unwrapped.export-bin-runs (godotPackages_4_6.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_6-mono.tests.unwrapped.export-runs (godotPackages_4_6.godot-mono.tests.unwrapped.export-runs)
- godot_4_6-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_6.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_6-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_6.godot-mono.tests.unwrapped.sdk-override.export-runs)
- nixpkgs-manual.tests.manpage-urls

  :white_check_mark: 9 tests built:

- godot-mono.tests.sdk-override.version (godotPackages.godot-mono.tests.sdk-override.version, godotPackages_4.godot-mono.tests.sdk-override.version, godotPackages_4_7.godot-mono.tests.sdk-override.version, godot_4-mono.tests.sdk-override.version, godot_4_7-mono.tests.sdk-override.version)
- godot-mono.tests.unwrapped.version (godot-mono.tests.unwrapped.sdk-override.version, godotPackages.godot-mono.tests.unwrapped.sdk-override.version, godotPackages.godot-mono.tests.unwrapped.version, godotPackages_4.godot-mono.tests.unwrapped.sdk-override.version, godotPackages_4.godot-mono.tests.unwrapped.version, godotPackages_4_7.godot-mono.tests.unwrapped.sdk-override.version, godotPackages_4_7.godot-mono.tests.unwrapped.version, godot_4-mono.tests.unwrapped.sdk-override.version, godot_4-mono.tests.unwrapped.version, godot_4_7-mono.tests.unwrapped.sdk-override.version, godot_4_7-mono.tests.unwrapped.version)
- godot-mono.tests.version (godotPackages.godot-mono.tests.version, godotPackages_4.godot-mono.tests.version, godotPackages_4_7.godot-mono.tests.version, godot_4-mono.tests.version, godot_4_7-mono.tests.version)
- godot_4_5-mono.tests.sdk-override.version (godotPackages_4_5.godot-mono.tests.sdk-override.version)
- godot_4_5-mono.tests.unwrapped.version (godot_4_5-mono.tests.unwrapped.sdk-override.version)
- godot_4_5-mono.tests.version (godotPackages_4_5.godot-mono.tests.version)
- godot_4_6-mono.tests.sdk-override.version (godotPackages_4_6.godot-mono.tests.sdk-override.version)
- godot_4_6-mono.tests.unwrapped.version (godot_4_6-mono.tests.unwrapped.sdk-override.version)
- godot_4_6-mono.tests.version (godotPackages_4_6.godot-mono.tests.version)

  :white_check_mark: 4 packages built:

- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- nixpkgs-manual
