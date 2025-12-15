From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 20:49:19 +0000
Message-ID: <470777.rc2620804891@nixpkgs.nixlore.dev>
In-Reply-To: <470777.patch.d63698f4e277@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.patch.d63698f4e277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620804891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
> @@ -13,13 +13,16 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  doCheck = false;
> +  pythonImportsCheck = [ "keyutils" ];
> +
>    postPatch = ''
>      substituteInPlace setup.py --replace '"pytest-runner"' ""
>    '';

Homepage is still wrong.
