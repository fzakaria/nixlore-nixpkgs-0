From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.udatetime: migrate to pyproject
Date: Sat, 25 Jul 2026 16:23:26 +0000
Message-ID: <545642.rc3650521600@nixpkgs.nixlore.dev>
In-Reply-To: <545642.rc3650519347@nixpkgs.nixlore.dev>
References: <545642@nixpkgs.nixlore.dev> <545642.rc3650519347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545642#discussion_r3650521600
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/udatetime/default.nix b/pkgs/development/python-modules/udatetime/default.nix
> @@ -2,18 +2,24 @@
> [...]
> +    inherit (finalAttrs) version;
>      hash = "sha256-sQvFVwaZpDinLitaZOdr2MKO4779FvIJOHpVB/oLgwE=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    # tests not included on pypi
>    doCheck = false;

welp, i guess i shouldn't trust comments anymore 🤣
