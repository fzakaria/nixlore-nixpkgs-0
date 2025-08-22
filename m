From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ament-cmake-core-jazzy: init at 2.5.4-1
Date: Fri, 22 Aug 2025 08:45:07 +0000
Message-ID: <435794.rc2293110096@nixpkgs.nixlore.dev>
In-Reply-To: <435794.rc2293105329@nixpkgs.nixlore.dev>
References: <435794@nixpkgs.nixlore.dev> <435794.rc2293105329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435794#discussion_r2293110096
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ament-cmake-core-jazzy/package.nix b/pkgs/by-name/am/ament-cmake-core-jazzy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [
> +    python3Packages.ament-package
> +    cmake
> +    python3Packages.catkin-pkg
> +  ];
> +
> +  meta = {
> +    description = "Core of the ament buildsystem in CMake.";

done
