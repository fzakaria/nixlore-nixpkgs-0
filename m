From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Mon, 03 Aug 2026 13:14:53 +0000
Message-ID: <540737.c5166780265@nixpkgs.nixlore.dev>
In-Reply-To: <540737@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737#issuecomment-5166780265
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## nixpkgs-review

❌ **failure** via [lucasew/nixcfg](https://github.com/lucasew/nixcfg) workflow

**Status and logs**: https://github.com/lucasew/nixcfg/actions/runs/30815860170

Targets: `x86_64-linux`, `aarch64-linux`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540737`
Commit: `1b0d37418e07b7b732dca341f07e6ef415c74509`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- flet-client-flutter
- python313Packages.flet
- python313Packages.flet-cli
- python313Packages.flet-desktop
- python313Packages.flet-web
- python314Packages.flet
- python314Packages.flet-cli
- python314Packages.flet-desktop
- python314Packages.flet-web

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- flet-client-flutter
- python313Packages.flet-cli
- python313Packages.flet-desktop
- python314Packages.flet-cli
- python314Packages.flet-desktop

  :white_check_mark: 4 packages built:

- python313Packages.flet
- python313Packages.flet-web
- python314Packages.flet
- python314Packages.flet-web

flet-client-flutter (aarch64)
`rive_native` Linux prebuilts are x86_64-only — linker skips incompatible `.a` files and fails to link `librive_native_plugin.so`. Cascades to `flet-cli` / `flet-desktop` (depend on the client).
