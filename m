From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk25: init at 25+36
Date: Sun, 28 Sep 2025 21:24:11 +0000
Message-ID: <446346.rc2386350114@nixpkgs.nixlore.dev>
In-Reply-To: <446346.rc2386271541@nixpkgs.nixlore.dev>
References: <446346@nixpkgs.nixlore.dev> <446346.rc2386271541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446346#discussion_r2386350114
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5304,21 +5310,34 @@ with pkgs;
> [...]
> -  jre21_minimal = callPackage ../development/compilers/openjdk/jre.nix {
> -    jdk = jdk21;
> -    jdkOnBuild = buildPackages.jdk21;
> -  };
> -  jre_minimal = callPackage ../development/compilers/openjdk/jre.nix {
> -    jdkOnBuild = buildPackages.jdk;
> -  };
> +  inherit

It groups the packages clearly together and makes nixpkgs-vet happy: https://github.com/NixOS/nixpkgs/blob/5b751d1b50366c18fc5ef7faa82f5d4d2b75ef47/pkgs/by-name/README.md#recommendation-for-new-packages-with-multiple-versions
