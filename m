From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sby: 0.61 -> 0.68
Date: Fri, 07 Aug 2026 14:48:54 +0000
Message-ID: <499109.r4883894954@nixpkgs.nixlore.dev>
In-Reply-To: <499109@nixpkgs.nixlore.dev>
References: <499109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499109#pullrequestreview-4883894954
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

darwin fails currently fails due to sv-lang being included to yosys and being marked broken on darwin. That should be resolved with https://github.com/NixOS/nixpkgs/pull/549755

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499109`
Commit: `6f0bb85d3c6c6b55c2920028b0f061199af975ab`

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- cynthion
- glasgow
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.cynthion
- python313Packages.luna-soc
- python313Packages.luna-usb
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cynthion
- python314Packages.luna-soc
- python314Packages.luna-usb
- sby

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- cynthion
- glasgow
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.cynthion
- python313Packages.luna-soc
- python313Packages.luna-usb
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cynthion
- python314Packages.luna-soc
- python314Packages.luna-usb
- sby

---
### `aarch64-darwin`

  :fast_forward: 15 packages marked as broken and skipped:

- cynthion
- glasgow
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.cynthion
- python313Packages.luna-soc
- python313Packages.luna-usb
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cynthion
- python314Packages.luna-soc
- python314Packages.luna-usb
- sby

Reviewed-by: karstx <karstx@users.noreply.github.com>
