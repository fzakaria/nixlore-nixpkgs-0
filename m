From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: disable libcosmicAppHook includeSettings by default
Date: Tue, 28 Oct 2025 22:18:52 +0000
Message-ID: <456211.rc2471209497@nixpkgs.nixlore.dev>
In-Reply-To: <456211.rc2469508833@nixpkgs.nixlore.dev>
References: <456211@nixpkgs.nixlore.dev> <456211.rc2469508833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456211#discussion_r2471209497
X-GitHub-Login: a-kenji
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

' (prime) is generally a pattern for a very much related function.
