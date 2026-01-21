From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valdi: add update script
Date: Wed, 21 Jan 2026 14:34:21 +0000
Message-ID: <472417.rc2712850363@nixpkgs.nixlore.dev>
In-Reply-To: <472417.patch.38bee55b4156@nixpkgs.nixlore.dev>
References: <472417@nixpkgs.nixlore.dev> <472417.patch.38bee55b4156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472417#discussion_r2712850363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valdi/package.nix b/pkgs/by-name/va/valdi/package.nix
> @@ -19,11 +19,13 @@ buildNpmPackage rec {
> [...]
>      description = "Cross-platform UI framework CLI by Snapchat";
>      homepage = "https://github.com/Snapchat/Valdi";
> -    license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ jonasfranke ];
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jonasfranke ];
>      mainProgram = "valdi";
>    };

Please don't undo the with lib removal.
