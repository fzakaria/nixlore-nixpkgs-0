From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: clean up arm overrides
Date: Thu, 17 Sep 2026 18:52:29 +0000
Message-ID: <563642.rc4040376127@nixpkgs.nixlore.dev>
In-Reply-To: <563642.patch.eb894c16f473@nixpkgs.nixlore.dev>
References: <563642@nixpkgs.nixlore.dev> <563642.patch.eb894c16f473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563642#discussion_r4040376127
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
> @@ -56,55 +56,32 @@ self: super:
> [...]
> -  hw-prim = dontCheck super.hw-prim;
>    hw-xml = dontCheck super.hw-xml;
> -  language-nix = dontCheck super.language-nix;
> -  lens-regex = dontCheck super.lens-regex;
>    meep = dontCheck super.meep;
> -  openapi3 = dontCheck super.openapi3;
>    orbits = dontCheck super.orbits;
> -  ranged-list = dontCheck super.ranged-list;

You need to reinstate this one since it still fails on aarch64-linux. Rest seems to work fine.
