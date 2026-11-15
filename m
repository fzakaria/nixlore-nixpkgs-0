From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lib,x}pdf: migrate to by-name
Date: Sun, 15 Nov 2026 16:12:20 +0000
Message-ID: <588634.rc4579155946@nixpkgs.nixlore.dev>
In-Reply-To: <588634.patch.cd33cd744842@nixpkgs.nixlore.dev>
References: <588634@nixpkgs.nixlore.dev> <588634.patch.cd33cd744842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588634#discussion_r4579155946
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpdf/package.nix b/pkgs/by-name/xp/xpdf/package.nix
> @@ -99,5 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>      platforms = lib.platforms.unix;
>      maintainers = with lib.maintainers; [ sikmir ];
> +    mainProgram = "xpdf";

Same here, this is unrelated.
