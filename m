From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 21:14:05 +0000
Message-ID: <470777.rc2620868948@nixpkgs.nixlore.dev>
In-Reply-To: <470777.patch.a92ed975d7e2@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.patch.a92ed975d7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620868948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12869,8 +12869,6 @@ self: super: with self; {
>  
>    pyairobotrest = callPackage ../development/python-modules/pyairobotrest { };
>  
> -  pyairports = callPackage ../development/python-modules/pyairports { };

We should add an alias for the removed package.
