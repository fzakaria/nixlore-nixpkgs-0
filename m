From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nix-required-mounts.presets.zluda.enable: init
Date: Thu, 19 Mar 2026 21:04:57 +0000
Message-ID: <501095.rc2962700591@nixpkgs.nixlore.dev>
In-Reply-To: <501095.patch.a8a1365dd293@nixpkgs.nixlore.dev>
References: <501095@nixpkgs.nixlore.dev> <501095.patch.a8a1365dd293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501095#discussion_r2962700591
X-GitHub-Login: jfly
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

The 226 perhaps could use a comment? Is it specific to your machine?
