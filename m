From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix-unstable: 2025-11-20 -> 2026-01-25
Date: Sat, 24 Jan 2026 21:25:10 +0000
Message-ID: <483460.rc2724623476@nixpkgs.nixlore.dev>
In-Reply-To: <483460.patch.68c04108e290@nixpkgs.nixlore.dev>
References: <483460@nixpkgs.nixlore.dev> <483460.patch.68c04108e290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483460#discussion_r2724623476
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -240646,7 +240646,7 @@ self: {
>            Cabal,
>            directory,
>            filepath,
> -          fltk_1_4,
> +          fltk14,

sorry i think i broke this in https://github.com/NixOS/nixpkgs/commit/1dbd8e14ef6fa8235e5e3800cb43238ee1b9b001
