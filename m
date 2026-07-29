From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aodhclient: 3.10.1 -> 3.11.0, rename from python3Packages.python-aodhclient to match python metadata
Date: Wed, 29 Jul 2026 19:03:58 +0000
Message-ID: <546717.rc3677294303@nixpkgs.nixlore.dev>
In-Reply-To: <546717.rc3677280435@nixpkgs.nixlore.dev>
References: <546717@nixpkgs.nixlore.dev> <546717.rc3677280435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546717#discussion_r3677294303
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aodhclient/default.nix b/pkgs/development/python-modules/aodhclient/default.nix
> @@ -30,8 +30,8 @@
>  }:
>  
>  buildPythonPackage (finalAttrs: {
> -  pname = "python-aodhclient";
> -  version = "3.10.1";
> +  pname = "aodhclient";
> +  version = "3.11.0";

bruh, I just forgot the very basis of packaging with nix    
Meanwhile, how, can the package be built with a wrong hash ?
