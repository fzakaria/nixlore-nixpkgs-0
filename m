From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: 2026.01.26-11 -> 2026.05.27-11, devendor dependencies
Date: Fri, 29 May 2026 13:42:14 +0000
Message-ID: <505908.rc3324702268@nixpkgs.nixlore.dev>
In-Reply-To: <505908.rc3073256877@nixpkgs.nixlore.dev>
References: <505908@nixpkgs.nixlore.dev> <505908.rc3073256877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505908#discussion_r3324702268
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/organicmaps/package.nix b/pkgs/by-name/or/organicmaps/package.nix
> @@ -18,42 +18,35 @@
> [...]
> -
> -    # Prefetch test data, or the build system will try to fetch it with git.
> -    ln -s ${world_feed_integration_tests_data} data/test_data/world_feed_integration_tests_data
> -  '';
> +  patches = [
> +    # Adds a missing find_package
> +    # https://github.com/organicmaps/organicmaps/pull/11902
> +    ./boost.patch

Updated
