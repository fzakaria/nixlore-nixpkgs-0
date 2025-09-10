From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluej: 5.2.0 -> 5.5.0, add weirdrock as maintainer, remove chvp
Date: Wed, 10 Sep 2025 03:58:14 +0000
Message-ID: <441639.rc2335485023@nixpkgs.nixlore.dev>
In-Reply-To: <441639.rc2335423798@nixpkgs.nixlore.dev>
References: <441639@nixpkgs.nixlore.dev> <441639.rc2335423798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441639#discussion_r2335485023
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluej/package.nix b/pkgs/by-name/bl/bluej/package.nix
> @@ -2,59 +2,97 @@
> [...]
> -    # We use the deb here. First instinct might be to go for the "generic" JAR
> -    # download, but that is actually a graphical installer that is much harder
> -    # to unpack than the deb.
> -    url = "https://www.bluej.org/download/files/BlueJ-linux-${
> -      builtins.replaceStrings [ "." ] [ "" ] version
> -    }.deb";
> -    sha256 = "sha256-sOT86opMa9ytxJlfURIsD06HiP+j+oz3lQ0DqmLV1wE=";
> +    url = "https://github.com/k-pet-group/BlueJ-Greenfoot/releases/latest/download/BlueJ-generic-${finalAttrs.version}.jar";

Thanks for catching that, I wrote this in class and I wasn't thinking :)
