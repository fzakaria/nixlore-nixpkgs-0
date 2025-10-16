From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Thu, 16 Oct 2025 02:04:54 +0000
Message-ID: <451514.rc2434365960@nixpkgs.nixlore.dev>
In-Reply-To: <451514.rc2433698453@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.rc2433698453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2434365960
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter-en/package.nix b/pkgs/by-name/on/onscripter-en/package.nix
> @@ -1,66 +1,88 @@
> [...]
>  
> -stdenv.mkDerivation (finalAttrs: {
> -  pname = "onscripter-en";
> -  version = "20110930";
> +let
> +  inherit (onscripter) stdenv;
> +in
> +onscripter.overrideAttrs (

I've now removed ONScripter EN because 1. there should be English support in ONScripter upstream, 2. I'm not a user of ONScripter EN so it's better for actual users to test and maintain the package if needed.
