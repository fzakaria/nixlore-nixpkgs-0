From: "rub-br" <rub-br@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Mon, 26 Oct 2026 11:13:22 +0000
Message-ID: <564215.rc4376590150@nixpkgs.nixlore.dev>
In-Reply-To: <564215.rc4365693592@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.rc4365693592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4376590150
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bioutils/default.nix b/pkgs/development/python-modules/bioutils/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "biocommons";
> +    repo = "bioutils";
> +    tag = finalAttrs.version;
> +    hash = "sha256-yrj68Z6F+owzcKvZjdQE+FQLjHHJSSbAkz/XRNbjzos=";
> +  };
> +  pyproject = true;

Thank you, added 👍
