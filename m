From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Sat, 17 Jan 2026 15:46:21 +0000
Message-ID: <479811.rc2701232337@nixpkgs.nixlore.dev>
In-Reply-To: <479811.patch.f10f92c23b2c@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev> <479811.patch.f10f92c23b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#discussion_r2701232337
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoralauncher/package.nix b/pkgs/by-name/pa/pandoralauncher/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  wayland,
> +  vulkan-loader,
> +  libGL,
> +  glfw3-minecraft,
> +  xorg,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "pandoralauncher";

The PR title says `pandora-launcher`, the package name is `pandoralauncher`. Either names are fine, but you have to choose one.
