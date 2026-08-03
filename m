From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 03 Aug 2026 21:13:39 +0000
Message-ID: <546306.rc3707722298@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.03592ade9afc@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.03592ade9afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3707722298
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix
> @@ -4,60 +4,91 @@
> [...]
>      owner = "e2b-dev";
>      repo = "E2B";
>      tag = "@e2b/python-sdk@${version}";
> -    hash = "sha256-6THRc4rv/mzOWbsN1FpUu56kjvHvVBssK2glNoGdSzI=";
> +    hash = "sha256-LcYrmko6KccSKaVLcUXGrfTTylQf47IUSHyM9USM76s=";
>    };
>  
>    sourceRoot = "${src.name}/packages/python-sdk";

```suggestion
  sourceRoot = "${finalAttrs.src.name}/packages/python-sdk";
```
