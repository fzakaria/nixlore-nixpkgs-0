From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildJavaPackage: init
Date: Mon, 12 Oct 2026 08:32:42 +0000
Message-ID: <571763.rc4246046558@nixpkgs.nixlore.dev>
In-Reply-To: <571763.patch.a89553c9bfcd@nixpkgs.nixlore.dev>
References: <571763@nixpkgs.nixlore.dev> <571763.patch.a89553c9bfcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571763#discussion_r4246046558
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3744,6 +3744,7 @@ with pkgs;
>  
>    graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });
>    buildGraalvmNativeImage = callPackage ../build-support/build-graalvm-native-image { };
> +  buildJavaPackage = callPackage ../build-support/build-java-package { };

IMO this should be moved right after the `openjdk_headless` declaration, rather than being with the `graalvm` declarations
