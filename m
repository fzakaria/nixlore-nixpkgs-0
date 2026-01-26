From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to pkgs/by-name
Date: Mon, 26 Jan 2026 14:11:40 +0000
Message-ID: <483842.rc2727763696@nixpkgs.nixlore.dev>
In-Reply-To: <483842.patch.aefc7acadd72@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev> <483842.patch.aefc7acadd72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842#discussion_r2727763696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supermin/package.nix b/pkgs/by-name/su/supermin/package.nix
> @@ -25,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
>      perl
>      pkg-config
>    ]
> -  ++ (with ocamlPackages; [
> +  ++ (with ocamlPackages'; [

```suggestion
  ++ (with ocaml-ng.ocamlPackages_4_14; [
```
