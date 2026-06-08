From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libmobility: init at 1.1.2
Date: Mon, 08 Jun 2026 23:58:59 +0000
Message-ID: <529697.rc3377027489@nixpkgs.nixlore.dev>
In-Reply-To: <529697.patch.90f84116c4d7@nixpkgs.nixlore.dev>
References: <529697@nixpkgs.nixlore.dev> <529697.patch.90f84116c4d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529697#discussion_r3377027489
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmobility/default.nix b/pkgs/development/python-modules/libmobility/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +  };
> +
> +  postPatch =
> +    # Various setup.py patches:
> +    # - Inject nix's cmakeFlags
> +    # - Patch install destination
> +    # - Don't let setuptools ship the `solvers/` directory as the package is already installed by
> +    #   cmake

Nit: the line break could have occurred early in the sentence.
