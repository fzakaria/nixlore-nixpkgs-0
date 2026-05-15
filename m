From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfr: build from source
Date: Fri, 15 May 2026 22:30:13 +0000
Message-ID: <509333.rc3251321978@nixpkgs.nixlore.dev>
In-Reply-To: <509333.patch.a8853705c896@nixpkgs.nixlore.dev>
References: <509333@nixpkgs.nixlore.dev> <509333.patch.a8853705c896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509333#discussion_r3251321978
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfr/package.nix b/pkgs/by-name/cf/cfr/package.nix
> @@ -1,39 +1,54 @@
> [...]
> -  fetchurl,
> -  jre,
> +  maven,
> +  jdk11,
>  }:
> -
> -stdenv.mkDerivation (finalAttrs: {
> +maven.buildMavenPackage rec {

```suggestion
maven.buildMavenPackage (finalAttrs: {
```

seems to be suppoted by `buildMavenPackage` now
