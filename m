From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: clean up Darwin patches
Date: Fri, 26 Jun 2026 07:23:59 +0000
Message-ID: <519065.rc3479806284@nixpkgs.nixlore.dev>
In-Reply-To: <519065.rc3328045573@nixpkgs.nixlore.dev>
References: <519065@nixpkgs.nixlore.dev> <519065.rc3328045573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519065#discussion_r3479806284
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/meta.nix b/pkgs/development/compilers/gcc/common/meta.nix
> @@ -27,6 +27,7 @@ in
>    '';
>  
>    platforms = platforms.unix;
> +  badPlatforms = lib.optionals (lib.versions.major version == "13") platforms.darwin;

Dropped. I haven’t tested the GNAT build, though.
