From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:41:34 +0000
Message-ID: <430180.rc2249268850@nixpkgs.nixlore.dev>
In-Reply-To: <430180@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249268850
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/eresi/package.nix b/pkgs/by-name/er/eresi/package.nix
> @@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
>    installTargets = lib.singleton "install" ++ lib.optional stdenv.hostPlatform.is64bit "install64";
>  
>    meta = {
> -    description = "ERESI Reverse Engineering Software Interface";
> +    description = "Reverse Engineering Software Interface";

Probably also
