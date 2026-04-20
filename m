From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cdemu: migrate to by-name and refactor definitions
Date: Mon, 20 Apr 2026 00:10:54 +0000
Message-ID: <458540.rc3107735907@nixpkgs.nixlore.dev>
In-Reply-To: <458540.patch.a156cab325be@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev> <458540.patch.a156cab325be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540#discussion_r3107735907
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/image-analyzer/package.nix b/pkgs/by-name/im/image-analyzer/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +}:
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "image-analyzer";
> +  version = "3.2.6";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/cdemu/image-analyzer-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-7I8RUgd+k3cEzskJGbziv1f0/eo5QQXn62wGh/Y5ozc=";

```suggestion
  version = "3.3.0";

  src = fetchurl {
    url = "mirror://sourceforge/cdemu/image-analyzer-${finalAttrs.version}.tar.xz";
    hash = "sha256-N2aufwYEBVx7z2Vo7Qi4DP2MsDXXr5LrQdeNYOtNGnU=";
```
