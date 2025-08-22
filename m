From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ament-cmake-core-jazzy: init at 2.5.4-1
Date: Fri, 22 Aug 2025 07:37:34 +0000
Message-ID: <435794.rc2292969891@nixpkgs.nixlore.dev>
In-Reply-To: <435794.patch.78b3de68a94e@nixpkgs.nixlore.dev>
References: <435794@nixpkgs.nixlore.dev> <435794.patch.78b3de68a94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435794#discussion_r2292969891
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ament-cmake-core-jazzy/package.nix b/pkgs/by-name/am/ament-cmake-core-jazzy/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    description = "The core of the ament buildsystem in CMake.
> +
> +    Several subcomponents provide specific funtionalities:
> +    * environment: provide prefix-level setup files
> +    * environment_hooks: provide package-level setup files and environment hooks
> +    * index: store information in an index and retrieve them without crawling
> +    * package_templates: templates from the ament_package Python package
> +    * symlink_install: use symlinks for CMake install commands";

Please respect https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
