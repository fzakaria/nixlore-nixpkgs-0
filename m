From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.1.42 -> 0.1.58
Date: Mon, 23 Mar 2026 14:11:03 +0000
Message-ID: <502565.rc2975301369@nixpkgs.nixlore.dev>
In-Reply-To: <502565.patch.3f461ca802a9@nixpkgs.nixlore.dev>
References: <502565@nixpkgs.nixlore.dev> <502565.patch.3f461ca802a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502565#discussion_r2975301369
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -37,16 +37,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    useNextest = true;
>  
>    cargoTestFlags = [
> -    "--bins"
> -
> +    # cli_* integration test target no longer exists in 0.1.58

This comment in package.nix is no longer needed because there is no cli_ dependent code anymore. Could you move this to the commit message or just remove it from here?
