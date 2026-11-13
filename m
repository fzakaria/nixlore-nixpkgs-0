From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] atopile: 0.12.5 -> 0.15.9
Date: Fri, 13 Nov 2026 09:30:43 +0000
Message-ID: <532805.rc4561720528@nixpkgs.nixlore.dev>
In-Reply-To: <532805.patch.6e93d2c26d1c@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev> <532805.patch.6e93d2c26d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805#discussion_r4561720528
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -125,121 +164,36 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  nativeCheckInputs = [ versionCheckHook ];
>  
>    meta = {
>      description = "Design circuit boards with code";
>      homepage = "https://atopile.io";
>      downloadPage = "https://github.com/atopile/atopile";
> -    changelog = "https://github.com/atopile/atopile/releases/tag/${finalAttrs.src.tag}";
> +    changelog = "https://github.com/atopile/atopile/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/atopile/atopile/releases/tag/${finalAttrs.src.tag}";
```
That was the right thing.
