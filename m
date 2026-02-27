From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycep-parser: fix build failure
Date: Fri, 27 Feb 2026 21:21:58 +0000
Message-ID: <494518.rc2866257861@nixpkgs.nixlore.dev>
In-Reply-To: <494518.patch.a21bd4bec0a3@nixpkgs.nixlore.dev>
References: <494518@nixpkgs.nixlore.dev> <494518.patch.a21bd4bec0a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494518#discussion_r2866257861
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycep-parser/default.nix b/pkgs/development/python-modules/pycep-parser/default.nix
> @@ -8,23 +8,34 @@
> [...]
> -    tag = version;
> +    tag = finalAttrs.version;
>      hash = "sha256-pEFgpLfGcJhUWfs/nG1r7GfIS045cfNh7MVQokluXmM=";
>    };
>  
> +  build-system = [ uv-build ];
> +
>    nativeBuildInputs = [ poetry-core ];

This can now be dropped.
