From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Thu, 23 Jul 2026 13:29:21 +0000
Message-ID: <544033.rc3638472063@nixpkgs.nixlore.dev>
In-Reply-To: <544033.patch.d1e64daf7486@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.patch.d1e64daf7486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r3638472063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix
> @@ -12,14 +13,50 @@
> [...]
> +in
>  mkKdeDerivation {
>    pname = "cantor";
>  
>    extraNativeBuildInputs = [
>      pkg-config
>      shared-mime-info
> +    patchelf

```suggestion
```
that"s in stdenv already
