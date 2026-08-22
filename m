From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.signxml: 4.5.1 -> 5.1.0; fixes for pyhanko, python-pskc
Date: Sat, 22 Aug 2026 18:49:43 +0000
Message-ID: <547907.rc3836757324@nixpkgs.nixlore.dev>
In-Reply-To: <547907.rc3833314188@nixpkgs.nixlore.dev>
References: <547907@nixpkgs.nixlore.dev> <547907.rc3833314188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547907#discussion_r3836757324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
> @@ -39,14 +39,14 @@
> [...]
>      owner = "MatthiasValvekens";
>      repo = "pyHanko";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-CY+YgUu8za5c0t2OKStKvCN9X8hVXT2sN42KSDiyMX8=";
> +    hash = "sha256-Dv1Pz4ri574vh50ter9TbFSvQ+0Mbbifw8kjjv04qs8=";
>    };
>  
>    sourceRoot = "${finalAttrs.src.name}/pkgs/pyhanko";

note: please do not rely on propagation of deps from other packages. When they change, we generate a lot of avoidable breakages.
