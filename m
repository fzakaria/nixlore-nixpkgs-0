From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.complexipy: init at 5.1.0
Date: Wed, 17 Dec 2025 07:50:49 +0000
Message-ID: <471486.rc2625965992@nixpkgs.nixlore.dev>
In-Reply-To: <471486.patch.8201743aa071@nixpkgs.nixlore.dev>
References: <471486@nixpkgs.nixlore.dev> <471486.patch.8201743aa071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471486#discussion_r2625965992
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/complexipy/default.nix b/pkgs/development/python-modules/complexipy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    typer
> +  ];
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +  ];
> +

Please try to run tests with `pytestCheckHook`, `unittestCheckHook` or manually
