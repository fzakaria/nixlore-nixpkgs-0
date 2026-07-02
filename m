From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shutilwhich: migrate to pyproject
Date: Thu, 02 Jul 2026 14:07:21 +0000
Message-ID: <537703.rc3513685213@nixpkgs.nixlore.dev>
In-Reply-To: <537703.rc3512848014@nixpkgs.nixlore.dev>
References: <537703@nixpkgs.nixlore.dev> <537703.rc3512848014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537703#discussion_r3513685213
X-GitHub-Login: MiniHarinn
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

Sure.
