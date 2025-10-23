From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.1.2 -> 1.2.0
Date: Thu, 23 Oct 2025 06:14:24 +0000
Message-ID: <454744.rc2454028099@nixpkgs.nixlore.dev>
In-Reply-To: <454744.patch.2a659cf16073@nixpkgs.nixlore.dev>
References: <454744@nixpkgs.nixlore.dev> <454744.patch.2a659cf16073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454744#discussion_r2454028099
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
> @@ -5,27 +5,27 @@
> [...]
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "ly";
> -  version = "1.1.2";
> +  version = "1.2.0";
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "AnErrupTion";

redirects to https://codeberg.org/fairyglade/ly, could you update here and in the `meta.homepage`
