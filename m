From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shutilwhich: migrate to pyproject
Date: Thu, 02 Jul 2026 12:03:47 +0000
Message-ID: <537703.rc3512848014@nixpkgs.nixlore.dev>
In-Reply-To: <537703.patch.4def1cade897@nixpkgs.nixlore.dev>
References: <537703@nixpkgs.nixlore.dev> <537703.patch.4def1cade897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537703#discussion_r3512848014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shutilwhich/default.nix b/pkgs/development/python-modules/shutilwhich/default.nix
> @@ -2,31 +2,38 @@
> [...]
>    };
>  
> +  build-system = [ setuptools ];
> +
>    nativeCheckInputs = [ pytest ];
>  
>    checkPhase = ''
>      pytest -rs

Can we use pytestCheckHook, too?
