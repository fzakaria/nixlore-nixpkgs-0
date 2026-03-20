From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nix-required-mounts.presets.zluda.enable: init
Date: Fri, 20 Mar 2026 14:33:46 +0000
Message-ID: <501095.rc2966123837@nixpkgs.nixlore.dev>
In-Reply-To: <501095.rc2962700591@nixpkgs.nixlore.dev>
References: <501095@nixpkgs.nixlore.dev> <501095.rc2962700591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501095#discussion_r2966123837
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
> @@ -62,21 +62,46 @@ let
> [...]
> +      onFeatures = [
> +        "cuda"
> +      ];
> +      paths = [
> +        "/run/opengl-driver"
> +        "/dev/dri"
> +        "/dev/kfd"
> +        "/sys/dev/char/226:*"

i will add a comment. 226 is an identifier for GPU devices.
