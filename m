From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgt-calc: 1.13.0 -> 1.14.0
Date: Mon, 19 Jan 2026 20:16:57 +0000
Message-ID: <481386.rc2705975970@nixpkgs.nixlore.dev>
In-Reply-To: <481386.patch.57671d17f212@nixpkgs.nixlore.dev>
References: <481386@nixpkgs.nixlore.dev> <481386.patch.57671d17f212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481386#discussion_r2705975970
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
> @@ -1,22 +1,39 @@
> [...]
> +      url = "https://github.com/KapJI/capital-gains-calculator/commit/ec7155c1256b876d5906a3885656489e9fdd798c.patch";
> +      hash = "sha256-pfGHSKuDRF0T1hP7kpRC285limd1voqLXcXCP7mAD3s=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    python3Packages.pythonRelaxDepsHook
> +  ];

It's already imported by `buildPythonApplication`.
