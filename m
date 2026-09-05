From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchao: 0.17.0 -> 0.18.0
Date: Sat, 05 Sep 2026 08:18:15 +0000
Message-ID: <559806.rc3939979367@nixpkgs.nixlore.dev>
In-Reply-To: <559806.rc3939972299@nixpkgs.nixlore.dev>
References: <559806@nixpkgs.nixlore.dev> <559806.rc3939972299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559806#discussion_r3939979367
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
> @@ -43,19 +44,19 @@ let
> [...]
> -    hash = "sha256-Mry6jsZKkoC8dq3fYNsRyGbL4+S8ZYuHpkETNDy5qsg=";
> +    hash = "sha256-szPyGqvvXSboDRcsLKAkXSBI+Kgx4Fganw/SlONimcY=";
>    };
>  
>    # AttributeError: 'typing.Union' object has no attribute '__module__' and no __dict__ for setting
>    # new attributes. Did you mean: '__reduce__'?
> -  disabled = pythonAtLeast "3.14";
> +  # disabled = pythonAtLeast "3.14";

Oopsie. Done.
