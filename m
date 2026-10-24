From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Sat, 24 Oct 2026 02:31:22 +0000
Message-ID: <564215.rc4365691924@nixpkgs.nixlore.dev>
In-Reply-To: <564215.patch.0e2405a6ccb9@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.patch.0e2405a6ccb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4365691924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hgvs/default.nix b/pkgs/development/python-modules/hgvs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "biocommons";
> +    repo = "hgvs";
> +    tag = finalAttrs.version;
> +    hash = "sha256-vW/gsLDq2wbvqa3535WLPy/qbSEIhXS/3tBU2CHy4P8=";
> +  };
> +
> +  pyproject = true;
> +

```suggestion
  version = "1.5.7";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "biocommons";
    repo = "hgvs";
    tag = finalAttrs.version;
    hash = "sha256-vW/gsLDq2wbvqa3535WLPy/qbSEIhXS/3tBU2CHy4P8=";
  };

```
