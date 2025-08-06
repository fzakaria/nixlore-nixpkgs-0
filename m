From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Wed, 06 Aug 2025 18:27:52 +0000
Message-ID: <431450.r3093706187@nixpkgs.nixlore.dev>
In-Reply-To: <431450@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#pullrequestreview-3093706187
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Q: Is the intended use case to allow out-of-tree module configurations (flake-parts, home-manager, nix-darwin, treefmt-nix, nixvim, etc) to use nixpkgs' maintainer module without having to implement their own?

I'm not really familiar with [modular services](https://nixos.org/manual/nixos/unstable/#modular-services). Are they also a non-nixos module configuration? EDIT: it seems these modules are intended to be imported into a `services` submodule hosted by NixOS, nix-darwin, etc?

---

Q: I assume `modules/` is intended to house all kinds of generic and/or non-nixos modules that end up being maintained in nixpkgs?

Without wanting to get ahead of ourselves, would it ever make sense to move the nixos modules to `modules/nixos`?

---

FYI: your "modular services" tracking link is broken. It should point to https://github.com/NixOS/nixpkgs/issues/428084 but currently points to _this_ PR.
