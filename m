From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nix-required-mounts.presets.zluda.enable: init
Date: Wed, 08 Apr 2026 15:12:29 +0000
Message-ID: <501095.rc3052319923@nixpkgs.nixlore.dev>
In-Reply-To: <501095.rc3052183968@nixpkgs.nixlore.dev>
References: <501095@nixpkgs.nixlore.dev> <501095.rc3052183968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501095#discussion_r3052319923
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
> @@ -67,6 +67,23 @@ let
> [...]
>      nvidia-gpu.unsafeFollowSymlinks = true;
> +
> +    zluda = {
> +      onFeatures = [
> +        "cuda"
> +      ];
> +      paths = [
> +        "/run/opengl-driver"

fixed.
