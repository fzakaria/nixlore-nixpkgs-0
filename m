From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Fri, 20 Feb 2026 05:33:56 +0000
Message-ID: <455432.rc2831462584@nixpkgs.nixlore.dev>
In-Reply-To: <455432.patch.7150940d6e41@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev> <455432.patch.7150940d6e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#discussion_r2831462584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7763,7 +7765,18 @@ self: super: with self; {
>  
>    kaldi-active-grammar = callPackage ../development/python-modules/kaldi-active-grammar { };
>  
> -  kaleido = callPackage ../development/python-modules/kaleido { };
> +  kaleido = callPackage ../development/python-modules/kaleido {
> +    plotly = plotly-bootstrap;
> +  };
> +

We can easily move the tests into passthru and avoid having to bootstrap this.
