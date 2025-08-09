From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qogir-cursors-recolored: init at 2023-10-03
Date: Sat, 09 Aug 2025 13:31:42 +0000
Message-ID: <432246.rc2264708834@nixpkgs.nixlore.dev>
In-Reply-To: <432246.r3102955542@nixpkgs.nixlore.dev>
References: <432246@nixpkgs.nixlore.dev> <432246.r3102955542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432246#discussion_r2264708834
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qogir-cursors-recolored/package.nix b/pkgs/by-name/qo/qogir-cursors-recolored/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  lib.checkListOfEnum
> +  "${pname}: gruvbox color variants"
> +  availableColorVariants.Gruvbox
> +  gruvboxColorVariants
> +  lib.checkListOfEnum
> +  "${pname}: original color variants"
> +  availableColorVariants.Original
> +  originalColorVariants

Perhaps there's a neater way to check these? `lib.asserts.*` should have a function that won't require 16 lines of input checks.
