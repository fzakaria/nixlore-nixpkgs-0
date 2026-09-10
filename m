From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sby: 0.68 -> 0.69
Date: Thu, 10 Sep 2026 19:30:44 +0000
Message-ID: <561980.rc3982753572@nixpkgs.nixlore.dev>
In-Reply-To: <561980.patch.d78d194694bc@nixpkgs.nixlore.dev>
References: <561980@nixpkgs.nixlore.dev> <561980.patch.d78d194694bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561980#discussion_r3982753572
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
> @@ -68,8 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    nativeCheckInputs = [
> -    python3
> -    python3.pkgs.xmlschema
> +    checkPythonEnv

running checks before didn't do anything, because the make test wouldn't have any target pregenerated to run against
