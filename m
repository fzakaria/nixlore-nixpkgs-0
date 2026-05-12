From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Bump JDK packages
Date: Tue, 12 May 2026 08:35:04 +0000
Message-ID: <519192.rc3224907304@nixpkgs.nixlore.dev>
In-Reply-To: <519192.rc3224837977@nixpkgs.nixlore.dev>
References: <519192@nixpkgs.nixlore.dev> <519192.rc3224837977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519192#discussion_r3224907304
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
> @@ -125,9 +125,9 @@ let
>        mv * $out
>      ''
>      + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      mkdir -p $out/Library/Java/JavaVirtualMachines
>        bundle=$out/Library/Java/JavaVirtualMachines/zulu-${lib.versions.major version}.jdk
> -      mv $out/zulu-${lib.versions.major version}.jdk $bundle
> +      mkdir -p $bundle
> +      mv $out/Contents $bundle

I double checked all directories and the directory structure seems to be equivalent.
