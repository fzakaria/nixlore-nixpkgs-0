From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Tue, 12 Sep 2023 14:51:45 +0000
Message-ID: <254299.rc1323167358@nixpkgs.nixlore.dev>
In-Reply-To: <254299.patch.ad3ba37b20ae@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.patch.ad3ba37b20ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1323167358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +        url = "https://patch-diff.githubusercontent.com/raw/Eisenwave/voxel-io/pull/4.diff";
> +        hash = "sha256-AuvjpTGBLKN0f47IoxIDkV32g9A/4RbvGBo3ToGiH/w=";
> +        stripLen = 1;
> +        extraPrefix = "voxelio/";
> +      }
> +    )
> +    # already fixed in upstream git head
> +    ./1.3.4-fix-type-mismatch.patch

We can't use fetchpatch?
