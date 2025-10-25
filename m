From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Sat, 25 Oct 2025 05:41:49 +0000
Message-ID: <452315.rc2462585230@nixpkgs.nixlore.dev>
In-Reply-To: <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2462585230
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
> @@ -58,4 +33,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      maintainers = [ ];
>      platforms = lib.platforms.all;
>    };
> +  makeFont =
> +    font:
> +    stdenvNoCC.mkDerivation {
> +      inherit (font) pname;
> +      inherit (fonts) version;

```suggestion
      inherit pname version;
```
