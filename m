From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toml11: only build tests when they're enabled & use system `doctest`/`nlohmann_json`
Date: Sun, 12 Oct 2025 22:38:32 +0000
Message-ID: <450200.c3395430267@nixpkgs.nixlore.dev>
In-Reply-To: <450200@nixpkgs.nixlore.dev>
References: <450200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450200#issuecomment-3395430267
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lix failed to build due to some of its Python dependencies, but I don't think the changes here would realistically impact its functionality (as this should functionally be a no-op on the final output)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450200 --package lix --package toml11 --package nix`
Commit: `632f34f0c0ecd14d2d0ef76f55407d9647b6ada2`

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- lix
- lix.debug (lix.debug.debug, lix.debug.dev, lix.debug.devdoc, lix.debug.doc, lix.debug.man)
- lix.dev (lix.dev.debug, lix.dev.dev, lix.dev.devdoc, lix.dev.doc, lix.dev.man)
- lix.devdoc (lix.devdoc.debug, lix.devdoc.dev, lix.devdoc.devdoc, lix.devdoc.doc, lix.devdoc.man)
- lix.doc (lix.doc.debug, lix.doc.dev, lix.doc.devdoc, lix.doc.doc, lix.doc.man)
- lix.man (lix.man.debug, lix.man.dev, lix.man.devdoc, lix.man.doc, lix.man.man)

  :white_check_mark: 5 packages built:

- nix
- nix.dev (nix.dev.dev, nix.dev.doc, nix.dev.man)
- nix.doc (nix.doc.dev, nix.doc.doc, nix.doc.man)
- nix.man (nix.man.dev, nix.man.doc, nix.man.man)
- toml11
