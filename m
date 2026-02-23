From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.foundrytools: init at 0.1.5
Date: Mon, 23 Feb 2026 23:23:02 +0000
Message-ID: <483275.rc2843586915@nixpkgs.nixlore.dev>
In-Reply-To: <483275.patch.20b6d30d2c40@nixpkgs.nixlore.dev>
References: <483275@nixpkgs.nixlore.dev> <483275.patch.20b6d30d2c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483275#discussion_r2843586915
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foundrytools/default.nix b/pkgs/development/python-modules/foundrytools/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    ufo-extractor
> +    ufo2ft
> +    ufolib2
> +  ];
> +
> +  meta = {
> +    description = "A library for working with fonts in Python";
> +    homepage = "https://github.com/ftCLI/FoundryTools";

```suggestion
    homepage = "https://github.com/ftCLI/FoundryTools";
    changelog = "https://github.com/ftCLI/FoundryTools/releases/tag/${finalAttrs.src.tag}";
```
