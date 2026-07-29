From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordbook: 0.4.0 -> 1.0.0
Date: Wed, 29 Jul 2026 18:20:59 +0000
Message-ID: <544444.rc3677001272@nixpkgs.nixlore.dev>
In-Reply-To: <544444.patch.d4aa3b61d14d@nixpkgs.nixlore.dev>
References: <544444@nixpkgs.nixlore.dev> <544444.patch.d4aa3b61d14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544444#discussion_r3677001272
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordbook/package.nix b/pkgs/by-name/wo/wordbook/package.nix
> @@ -33,33 +50,54 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> +          ps: with ps; [
> +            pygobject3
> +            backports-zstd
> +            rapidfuzz
> +            pydantic
> +          ]
> +        )
> +      }/${python3.sitePackages}"

would `--prefix PYTHONPATH : "$PYTHONPATH`
or `--prefix PYTHONPATH : "$program_PYTHONPATH` maybe do the trick?
