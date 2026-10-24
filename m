From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Sat, 24 Oct 2026 02:32:24 +0000
Message-ID: <564215.rc4365694273@nixpkgs.nixlore.dev>
In-Reply-To: <564215.patch.382bad066b1c@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.patch.382bad066b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4365694273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biocommons-seqrepo/default.nix b/pkgs/development/python-modules/biocommons-seqrepo/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  vcrpy,
> +  htslib,
> +  lib,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "biocommons.seqrepo";
> +  version = "0.6.11";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
