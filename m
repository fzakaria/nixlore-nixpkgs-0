From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nxv: 0.1.4 -> 0.6.0
Date: Tue, 28 Jul 2026 13:28:40 +0000
Message-ID: <544893.rc3665889369@nixpkgs.nixlore.dev>
In-Reply-To: <544893.rc3648225701@nixpkgs.nixlore.dev>
References: <544893@nixpkgs.nixlore.dev> <544893.rc3648225701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544893#discussion_r3665889369
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxv/package.nix b/pkgs/by-name/nx/nxv/package.nix
> @@ -32,14 +31,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      '';
>      homepage = "https://nxv.urandom.io";
>      changelog = "https://github.com/utensils/nxv/blob/${finalAttrs.src.tag}/CHANGELOG.md";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ yiyu ];
> +    maintainers = with lib.maintainers; [
> +      yiyu
> +      jamesbrink

Done — split into a separate `nxv: add jamesbrink as maintainer` commit. The bump commit now only contains the version update; final tree is unchanged.
