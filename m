From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys: 0.62 -> 0.67
Date: Wed, 15 Jul 2026 12:41:47 +0000
Message-ID: <542197.c4980680925@nixpkgs.nixlore.dev>
In-Reply-To: <542197@nixpkgs.nixlore.dev>
References: <542197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542197#issuecomment-4980680925
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only failure is `glasgow`, which is pre-existing on master and unrelated to this bump. Fixed separately in #542220.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542197`
Commit: `edc7beb2db9614964459226f3755de03d0c74c1f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- glasgow

  :white_check_mark: 22 packages built:

- cynthion (python314Packages.cynthion)
- fusesoc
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
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- sby
- silice
- yosys-bluespec
- yosys-ghdl

---
### `aarch64-linux`

  :x: 1 package failed to build:

- glasgow

  :white_check_mark: 22 packages built:

- cynthion (python314Packages.cynthion)
- fusesoc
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
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- sby
- silice
- yosys-bluespec
- yosys-ghdl

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- glasgow

  :white_check_mark: 22 packages built:

- cynthion (python314Packages.cynthion)
- fusesoc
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
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- yosys (python314Packages.yosys)
- sby
- silice
- yosys-bluespec
- yosys-ghdl
