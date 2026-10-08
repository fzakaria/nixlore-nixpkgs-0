From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Thu, 08 Oct 2026 12:40:23 +0000
Message-ID: <564215.rc4219028064@nixpkgs.nixlore.dev>
In-Reply-To: <564215.patch.dce99dc62f94@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.patch.dce99dc62f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4219028064
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/refgen-detector/default.nix b/pkgs/development/python-modules/refgen-detector/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    repo = "refgenDetector";
> +    rev = "ea0d833e1d667c846e1cb985eedfbc79be558740"; # V3.0.6 but not tag yet
> +    hash = "sha256-Wa+rk6XxWlYgYFDXz/ygABYl6unvtFJ8g7Va/D/CRF8=";
> +  };
> +
> +  format = "setuptools";
> +
> +  nativeBuildInputs = [ pkgs.xz ];

```suggestion
  nativeBuildInputs = [ xz ];
```
import this above please
