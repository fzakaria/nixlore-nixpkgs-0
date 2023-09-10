From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Sun, 10 Sep 2023 09:15:52 +0000
Message-ID: <254299.rc1320729949@nixpkgs.nixlore.dev>
In-Reply-To: <254299.r1618781903@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.r1618781903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1320729949
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19882,6 +19882,8 @@ with pkgs;
>  
>    obelisk = callPackage ../development/tools/ocaml/obelisk { menhir = ocamlPackages.menhir; };
>  
> +  obj2voxel = callPackage ../tools/graphics/obj2voxel { };

Could you also switch this to the new `by-name` structure introduced in #237439 ?
