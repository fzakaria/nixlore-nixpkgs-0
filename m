From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: `__structuredAttrs`
Date: Tue, 14 Apr 2026 20:18:57 +0000
Message-ID: <509957.c4246858727@nixpkgs.nixlore.dev>
In-Reply-To: <509957@nixpkgs.nixlore.dev>
References: <509957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509957#issuecomment-4246858727
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `__structuredAttrs` in the nixpkgs manual

`__structuredAttrs` is a nix feature, not a nixpkgs feature. Its primary documentation should be in the _nix_ manual.

I found existing documentation at:
- https://nix.dev/manual/nix/2.32/store/building.html#builder-execution
- https://nix.dev/manual/nix/2.32/language/advanced-attributes.html#adv-attr-structuredAttrs

The nixpkgs manual can and should still document how it relates to nixpkgs; e.g. the requirement that new packages can be built with it enabled. The nixpkgs manual could also link to the relevant nix manual sections.
