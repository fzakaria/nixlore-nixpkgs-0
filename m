From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: add exportOnShutdown option, set in installer
Date: Fri, 04 Dec 2026 15:12:11 +0000
Message-ID: <590221.rc4801651160@nixpkgs.nixlore.dev>
In-Reply-To: <590221.rc4624446510@nixpkgs.nixlore.dev>
References: <590221@nixpkgs.nixlore.dev> <590221.rc4624446510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590221#discussion_r4801651160
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -382,6 +386,16 @@ in
>          '';
>        };
>  
> +      exportOnShutdown = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;

Because it follows upstream. You're welcome to change it on your systems/configs.
