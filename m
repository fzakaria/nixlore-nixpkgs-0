From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildJavaPackage: init
Date: Wed, 14 Oct 2026 21:25:20 +0000
Message-ID: <571763.rc4276433600@nixpkgs.nixlore.dev>
In-Reply-To: <571763.rc4246046558@nixpkgs.nixlore.dev>
References: <571763@nixpkgs.nixlore.dev> <571763.rc4246046558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571763#discussion_r4276433600
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3744,6 +3744,7 @@ with pkgs;
>  
>    graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });
>    buildGraalvmNativeImage = callPackage ../build-support/build-graalvm-native-image { };
> +  buildJavaPackage = callPackage ../build-support/build-java-package { };

I agree.
