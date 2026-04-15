From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fli: init at 0.8.4
Date: Wed, 15 Apr 2026 08:46:51 +0000
Message-ID: <509495.rc3085174550@nixpkgs.nixlore.dev>
In-Reply-To: <509495.rc3083150387@nixpkgs.nixlore.dev>
References: <509495@nixpkgs.nixlore.dev> <509495.rc3083150387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509495#discussion_r3085174550
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fli/default.nix b/pkgs/development/python-modules/fli/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    typer
> +  ];
> +
> +  pythonImportsCheck = [ "fli" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

fixed, thank you!
