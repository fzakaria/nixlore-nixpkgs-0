From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk25: init at 25+36
Date: Sun, 28 Sep 2025 18:54:06 +0000
Message-ID: <446346.rc2386271541@nixpkgs.nixlore.dev>
In-Reply-To: <446346.patch.06fa0a1e6421@nixpkgs.nixlore.dev>
References: <446346@nixpkgs.nixlore.dev> <446346.patch.06fa0a1e6421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446346#discussion_r2386271541
X-GitHub-Login: FliegendeWurst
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

I don't understand the reason for this refactor. Is the `inherit` version beneficial in some way?
