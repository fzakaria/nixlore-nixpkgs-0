From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Sat, 24 Oct 2026 02:30:45 +0000
Message-ID: <564215.rc4365690406@nixpkgs.nixlore.dev>
In-Reply-To: <564215.patch.dce99dc62f94@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.patch.dce99dc62f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4365690406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/refgen-detector/default.nix b/pkgs/development/python-modules/refgen-detector/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "EGA-archive";
> +    repo = "refgenDetector";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-W4mywVm+iF5yaaWI6Liv1ilz5ZhBoI6PqWckcbe1NjI=";
> +  };
> +
> +  format = "setuptools";

```suggestion
```
that is deprecated, please set pyproject = true and fill build-system
