From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scanpy: 1.12.5 -> 1.13.0
Date: Fri, 13 Nov 2026 19:48:40 +0000
Message-ID: <587720.rc4567886516@nixpkgs.nixlore.dev>
In-Reply-To: <587720.patch.c26bcab0ead6@nixpkgs.nixlore.dev>
References: <587720@nixpkgs.nixlore.dev> <587720.patch.c26bcab0ead6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587720#discussion_r4567886516
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
> @@ -90,11 +98,11 @@ buildPythonPackage (finalAttrs: {
>  
>    dependencies = [
>      anndata
> +    array-api-compat
>      certifi

No longer depends on certifi.
