From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nh: Add options for specific flakes
Date: Thu, 31 Jul 2025 16:37:49 +0000
Message-ID: <429190.rc2245875099@nixpkgs.nixlore.dev>
In-Reply-To: <429190.patch.78a645a3fe86@nixpkgs.nixlore.dev>
References: <429190@nixpkgs.nixlore.dev> <429190.patch.78a645a3fe86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429190#discussion_r2245875099
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -28,15 +28,48 @@ in
> [...]
>          variables that will take priority.
>  
> -        - `NH_OS_FLAKE`: will take priority for `nh os` commands.
> -        - `NH_HOME_FLAKE`: will take priority for `nh home` commands.
> -        - `NH_DARWIN_FLAKE`: will take priority for `nh darwin` commands.
> +        - `osFlake`: will take priority for `nh os` commands.
> +        - `homeFlake`: will take priority for `nh home` commands.
> +        - `darwinFlake`: will take priority for `nh darwin` commands.

we're talking about the environment variables, not the nix options here. this change should be reverted
