From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xtb: init at 6.7.1
Date: Fri, 12 Jun 2026 17:24:01 +0000
Message-ID: <530405.rc3405092921@nixpkgs.nixlore.dev>
In-Reply-To: <530405.rc3391843467@nixpkgs.nixlore.dev>
References: <530405@nixpkgs.nixlore.dev> <530405.rc3391843467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530405#discussion_r3405092921
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numsa/package.nix b/pkgs/by-name/nu/numsa/package.nix
> @@ -0,0 +1,107 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +
> +  buildType ? "meson",

For the other packages there is, yes. CP2K's build system requires them to be built with CMake to be found, while the ecosystem of the Grimme group often plays nicer with Meson.
