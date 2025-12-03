From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix cygwin build
Date: Wed, 03 Dec 2025 17:54:11 +0000
Message-ID: <467538.rc2586095847@nixpkgs.nixlore.dev>
In-Reply-To: <467538@nixpkgs.nixlore.dev>
References: <467538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467538#discussion_r2586095847
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
> @@ -102,16 +108,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    configureFlags = lib.optional (!xarSupport) "--without-xml2";
> 
> -  preBuild = lib.optionalString stdenv.hostPlatform.isCygwin ''
> -    echo "#include <windows.h>" >> config.h
> -  '';
> +  preBuild = [ ];
> 
>    # https://github.com/libarchive/libarchive/issues/1475

```suggestion
```
