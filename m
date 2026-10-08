From: "rub-br" <rub-br@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Thu, 08 Oct 2026 14:15:48 +0000
Message-ID: <564215.rc4220057633@nixpkgs.nixlore.dev>
In-Reply-To: <564215.rc4219003296@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.rc4219003296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4220057633
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bioutils/default.nix b/pkgs/development/python-modules/bioutils/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pythonImportsCheck = [ "bioutils" ];
> +
> +  meta = {
> +    changelog = "https://github.com/biocommons/bioutils/releases/tag/${finalAttrs.src.tag}";
> +    description = "bioutils provides some common utilities and lookup tables for bioinformatics.";
> +    homepage = "https://biocommons.org/en/latest/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ rub-br ];

Good point, I've added it to the `refgen-detector`, the others does not have executables.
