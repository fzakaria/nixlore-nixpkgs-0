From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sv-lang: fix build on darwin
Date: Thu, 06 Aug 2026 06:06:18 +0000
Message-ID: <549755.c5201001995@nixpkgs.nixlore.dev>
In-Reply-To: <549755@nixpkgs.nixlore.dev>
References: <549755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549755#issuecomment-5201001995
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fusosoc fails to build due to verilator having a preexisting build failure on darwin. Addressed in https://github.com/NixOS/nixpkgs/pull/549809

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `a3912276dd367e500ff11f723052669ba6d6850b`

---
### `x86_64-linux`

---
### `aarch64-linux`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- openroad
- veridian

  :x: 1 package failed to build:

- fusesoc

  :white_check_mark: 26 packages built:

- cynthion
- glasgow
- mcy
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.cynthion
- python313Packages.edalize
- python313Packages.luna-soc
- python313Packages.luna-usb
- python313Packages.yosys
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cynthion
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- sby
- silice
- sv-lang
- sv-lang_10
- sv-lang_9
- yosys-bluespec
- yosys-ghdl
