From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.polyfactory: 2.19.0 -> 2.22.1
Date: Fri, 25 Jul 2025 13:30:53 +0000
Message-ID: <428302.rc2231093812@nixpkgs.nixlore.dev>
In-Reply-To: <428302.patch.79dbd8bb9cad@nixpkgs.nixlore.dev>
References: <428302@nixpkgs.nixlore.dev> <428302.patch.79dbd8bb9cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428302#discussion_r2231093812
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
> @@ -14,21 +14,25 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-0VsH2J+vEk3cF7AYvirnXPupSLE2EGrp9FF+/EOWAbw=";
> +    hash = "sha256-PzMl0LHBs3cmV4OEj/aTDq0peN/ALXNp5rijuTwU31A=";
>    };
>  
> +  postPatch = ''
> +    # beanie donesn't exist in nixpkgs
> +    rm tests/test_beanie_factory.py

`disabledTestPaths`?
