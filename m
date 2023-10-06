From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Fri, 06 Oct 2023 23:17:01 +0000
Message-ID: <254299.rc1349385303@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1323168033@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1323168033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1349385303
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -0,0 +1,75 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, static ? stdenv.hostPlatform.isStatic
> +, config

Done.
