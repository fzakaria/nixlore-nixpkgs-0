From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Mon, 03 Aug 2026 11:26:29 +0000
Message-ID: <540737.c5165716905@nixpkgs.nixlore.dev>
In-Reply-To: <540737@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737#issuecomment-5165716905
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## nixpkgs-review

❌ **failure** via [lucasew/nixcfg](https://github.com/lucasew/nixcfg) workflow

**Status and logs**: https://github.com/lucasew/nixcfg/actions/runs/30808183637

Targets: `x86_64-linux`, `aarch64-linux`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540737`
Commit: `c209bafba8d62ed87e54c229c73d13f360062b73`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.flet
- python313Packages.flet-cli
- python313Packages.flet-desktop
- python313Packages.flet-web
- python314Packages.flet
- python314Packages.flet-cli
- python314Packages.flet-desktop
- python314Packages.flet-web

  :white_check_mark: 1 package built:

- flet-client-flutter

python313Packages.flet / python314Packages.flet
```
The 'flet' derivation has version '0.85.3' but .dist-info/METADATA specifies version '0.1.0'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```
---
### `aarch64-linux`

  :x: 9 packages failed to build:

- flet-client-flutter
- python313Packages.flet
- python313Packages.flet-cli
- python313Packages.flet-desktop
- python313Packages.flet-web
- python314Packages.flet
- python314Packages.flet-cli
- python314Packages.flet-desktop
- python314Packages.flet-web

flet-client-flutter (aarch64)
`rive_native` Linux prebuilts are x86_64-only — linker skips incompatible `.a` files (`librive`, `liblibwebp`, …) and fails to link `librive_native_plugin.so`.

python313Packages.flet / python314Packages.flet
Same as x86_64: derivation version `0.85.3` vs METADATA `0.1.0`.
