From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.wandb: 0.25.0 -> 0.25.1
Date: Mon, 23 Mar 2026 22:50:40 +0000
Message-ID: <501733.rc2978054916@nixpkgs.nixlore.dev>
In-Reply-To: <501733.patch.541c2f665aee@nixpkgs.nixlore.dev>
References: <501733@nixpkgs.nixlore.dev> <501733.patch.541c2f665aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501733#discussion_r2978054916
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -47,21 +47,16 @@
> [...]
> -    hash = "sha256-pLn3fq6SDstkRIv+1fj1yEGTlAd1IAiVgRu25CnEV8E=";
> +    hash = "sha256-mjl4s3uUEdwPTvyq5HGDtxxREdnHAmUU8IpN/7+YxTc=";
>    };
>  
> -  postPatch = ''
> -    substituteInPlace requirements.txt setup.cfg \
> -      --replace-fail typer-slim typer
> -  '';

Fixed in https://github.com/explosion/spaCy/pull/13922
