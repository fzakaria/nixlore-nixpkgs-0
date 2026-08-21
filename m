From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.signxml: 4.5.1 -> 5.1.0; fixes for pyhanko, python-pskc
Date: Fri, 21 Aug 2026 21:47:39 +0000
Message-ID: <547907.rc3833937506@nixpkgs.nixlore.dev>
In-Reply-To: <547907.rc3833314188@nixpkgs.nixlore.dev>
References: <547907@nixpkgs.nixlore.dev> <547907.rc3833314188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547907#discussion_r3833937506
X-GitHub-Login: antonmosich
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

Sorry, I missed that. It is still needed for pyhanko-cli, and was until now propagated I believe, so I moved it over there.
