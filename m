From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add disable-hooks and enable-hooks options
Date: Fri, 16 Jan 2026 23:28:59 +0000
Message-ID: <480839.rc2700320461@nixpkgs.nixlore.dev>
In-Reply-To: <480839.patch.0420b1de9dff@nixpkgs.nixlore.dev>
References: <480839@nixpkgs.nixlore.dev> <480839.patch.0420b1de9dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480839#discussion_r2700320461
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -120,6 +120,26 @@
>  
>          package = lib.mkPackageOption pkgs "nvidia-container-toolkit" { };
>  
> +        disable-hooks = lib.mkOption {
> +          type = lib.types.listOf lib.types.str;

Why not nonEmptyStr? Same comment for `enable-hooks`.
