From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Wed, 27 Aug 2025 14:24:23 +0000
Message-ID: <437306.rc2304098164@nixpkgs.nixlore.dev>
In-Reply-To: <437306.rc2302347246@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev> <437306.rc2302347246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#discussion_r2304098164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8729,6 +8729,8 @@ self: super: with self; {
>  
>    lsprotocol = callPackage ../development/python-modules/lsprotocol { };
>  
> +  lsprotocol2023 = callPackage ../development/python-modules/lsprotocol/2023.nix { };

I think the ones without an underscore are like that because the package has that number in it. Normally versions are separated with an underscore.
