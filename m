From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package.nix
Date: Thu, 25 Sep 2025 05:22:17 +0000
Message-ID: <445939.rc2377763111@nixpkgs.nixlore.dev>
In-Reply-To: <445939.patch.724e387d0a92@nixpkgs.nixlore.dev>
References: <445939@nixpkgs.nixlore.dev> <445939.patch.724e387d0a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445939#discussion_r2377763111
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base16-schemes/package.nix b/pkgs/by-name/ba/base16-schemes/package.nix
> @@ -5,13 +5,13 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "base16-schemes";
> -  version = "0-unstable-2025-06-04";
> +  version = "unstable-2025-9-25";

```suggestion
  version = "0-unstable-2025-09-25";
```
