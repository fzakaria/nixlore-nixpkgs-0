From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Sat, 24 Oct 2026 02:31:28 +0000
Message-ID: <564215.rc4365692150@nixpkgs.nixlore.dev>
In-Reply-To: <564215.patch.0e2405a6ccb9@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.patch.0e2405a6ccb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4365692150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hgvs/default.nix b/pkgs/development/python-modules/hgvs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    changelog = "https://github.com/biocommons/hgvs/releases/tag/${finalAttrs.src.tag}";
> +    description = "Python library to parse, format, validate, normalize, and map sequence variants according to HGVS Nomenclature";
> +    homepage = "https://hgvs-nomenclature.org/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ rub-br ];
> +  };
> +
> +})

```suggestion
  };
})
```
