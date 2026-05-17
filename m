From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dexed: Fix darwin build
Date: Sun, 17 May 2026 14:46:07 +0000
Message-ID: <521027.rc3254817852@nixpkgs.nixlore.dev>
In-Reply-To: <521027.patch.e7a73d94b2bd@nixpkgs.nixlore.dev>
References: <521027@nixpkgs.nixlore.dev> <521027.patch.e7a73d94b2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521027#discussion_r3254817852
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
> @@ -27,6 +28,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-9EbaME3kw2ptCWpaV9CnM0j5HOof264s5iFoOTcjwNg=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # https://github.com/asb2m10/dexed/pull/523
    (fetchpatch {
```
