From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.9.91 -> 1.0.4
Date: Sun, 14 Dec 2025 14:50:05 +0000
Message-ID: <455701.rc2617202870@nixpkgs.nixlore.dev>
In-Reply-To: <455701.patch.43ffb7cf63e9@nixpkgs.nixlore.dev>
References: <455701@nixpkgs.nixlore.dev> <455701.patch.43ffb7cf63e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455701#discussion_r2617202870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qj/qjackctl/package.nix b/pkgs/by-name/qj/qjackctl/package.nix
> @@ -7,28 +7,27 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  version = "0.9.91";
> +  version = "1.0.4";
>    pname = "qjackctl";
>  
>    # some dependencies such as killall have to be installed additionally

This should be added to the wrapper and be prefixed to PATH and not be a comment in the package
