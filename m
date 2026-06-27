From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Sat, 27 Jun 2026 06:08:23 +0000
Message-ID: <534150.rc3485411881@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3485411881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
> @@ -2,58 +2,65 @@
> [...]
> +    # by generating dummy JAR files before Gradle resolves the classpath.
> +    mkdir -p dummy_dir
> +
> +    mkdir -p core/build/libs
> +    jar cf core/build/libs/core-24.12.jar -C dummy_dir .
> +
> +    mkdir -p swing/build/libs
> +    jar cf swing/build/libs/swing-24.12.jar -C dummy_dir .

The version number should also be substituted here
