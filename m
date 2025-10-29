From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: disable libcosmicAppHook includeSettings by default
Date: Wed, 29 Oct 2025 09:03:05 +0000
Message-ID: <456211.rc2472209721@nixpkgs.nixlore.dev>
In-Reply-To: <456211.rc2469508833@nixpkgs.nixlore.dev>
References: <456211@nixpkgs.nixlore.dev> <456211.rc2469508833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456211#discussion_r2472209721
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
> @@ -25,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    nativeBuildInputs = [
>      just
> -    libcosmicAppHook
> +    libcosmicAppHook'

Would something like `libcosmicAppHookNoSettings` be preferred for clarity?
If so, I would apply the same change to [cosmic-settings](https://github.com/NixOS/nixpkgs/blob/038f97cafc9281b42bb6a6e045b72192dc1df341/pkgs/by-name/co/cosmic-settings/package.nix#L24)
