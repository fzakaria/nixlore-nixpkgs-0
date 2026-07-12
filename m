From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Sun, 12 Jul 2026 20:04:41 +0000
Message-ID: <536489.rc3567024014@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3566771902@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3566771902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3567024014
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -313,6 +313,8 @@ with pkgs;
>  
>    buildLakePackage = callPackage ../build-support/lake { };
>  
> +  buildOpenSCADPackage = callPackage ../build-support/build-openscad-package { };
> +

Let's keep it under openscadPackages
