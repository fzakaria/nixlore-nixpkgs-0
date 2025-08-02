From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_4: 3.4.28 -> 3.4.37
Date: Sat, 02 Aug 2025 17:12:02 +0000
Message-ID: <430420.rc2249326095@nixpkgs.nixlore.dev>
In-Reply-To: <430420.patch.db05d3b4a277@nixpkgs.nixlore.dev>
References: <430420@nixpkgs.nixlore.dev> <430420.patch.db05d3b4a277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430420#discussion_r2249326095
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10136,7 +10136,7 @@ with pkgs;
>    };
>  
>    etcd = etcd_3_5;
> -  etcd_3_4 = callPackage ../servers/etcd/3.4.nix { };
> +  etcd_3_4 = callPackage ../servers/etcd/3_4 { };

The underscore (`_`) is on purpose to standardize. 3.5 is changed in another PR.
