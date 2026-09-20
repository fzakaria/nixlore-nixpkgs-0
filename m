From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: add yvnth as maintainer
Date: Sun, 20 Sep 2026 20:05:41 +0000
Message-ID: <562893.rc4057949178@nixpkgs.nixlore.dev>
In-Reply-To: <562893.patch.e8f558638f01@nixpkgs.nixlore.dev>
References: <562893@nixpkgs.nixlore.dev> <562893.patch.e8f558638f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562893#discussion_r4057949178
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
> @@ -68,8 +68,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      mainProgram = "scenefx";
> -    maintainers = with lib.maintainers; [ swarsel ];
> +    maintainers = with lib.maintainers; [
> +      swarsel
> +      yvnth
> +    ];
>      pkgConfigModules = [ "scenefx-${lib.versions.majorMinor finalAttrs.version}" ];
> -    platforms = lib.platforms.all;

Please undo this change.
