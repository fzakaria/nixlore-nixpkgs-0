From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: refactor icon theme derivations
Date: Sat, 23 Aug 2025 14:44:33 +0000
Message-ID: <433107.rc2296114728@nixpkgs.nixlore.dev>
In-Reply-To: <433107.r3148242958@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev> <433107.r3148242958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107#discussion_r2296114728
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -12,25 +12,28 @@
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "gruvbox-plus-icons";
> -  version = "6.3.0";
> +  version = "6.2.0";

Would you mind keeping this package at the latest version? It was just updated recently 🙂
