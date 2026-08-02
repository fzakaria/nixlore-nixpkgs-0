From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: add slang support
Date: Sun, 02 Aug 2026 07:01:41 +0000
Message-ID: <548109.r4837560077@nixpkgs.nixlore.dev>
In-Reply-To: <548109@nixpkgs.nixlore.dev>
References: <548109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548109#pullrequestreview-4837560077
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realise slang was already packaged, thanks for adding here!

[It is marked broken on darwin](https://github.com/NixOS/nixpkgs/blob/1681e76bd69a4fd0be27552e93b1abdec67392d5/pkgs/by-name/sv/sv-lang_9/package.nix#L68) though, and including it prevents all of the downsteam packages from building on darwin.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548109`
Commit: `f160542b8d4574d5962a8af2232add2e536a05ac`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- cynthion
- fusesoc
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
- yosys-bluespec
- yosys-ghdl

---
### `aarch64-linux`

  :white_check_mark: 24 packages built:

- cynthion
- fusesoc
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
- yosys-bluespec
- yosys-ghdl
