From: "rub-br" <rub-br@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Thu, 08 Oct 2026 14:17:49 +0000
Message-ID: <564215.rc4220081140@nixpkgs.nixlore.dev>
In-Reply-To: <564215.rc4219078201@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.rc4219078201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4220081140
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/refgen-detector/default.nix b/pkgs/development/python-modules/refgen-detector/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    hash = "sha256-Wa+rk6XxWlYgYFDXz/ygABYl6unvtFJ8g7Va/D/CRF8=";
> +  };
> +
> +  format = "setuptools";
> +
> +  nativeBuildInputs = [ pkgs.xz ];
> +
> +  preBuild = ''

Yeah agree!
