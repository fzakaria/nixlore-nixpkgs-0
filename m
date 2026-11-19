From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: add exportOnShutdown option, set in installer
Date: Thu, 19 Nov 2026 14:32:18 +0000
Message-ID: <590221.rc4630183200@nixpkgs.nixlore.dev>
In-Reply-To: <590221.rc4624446510@nixpkgs.nixlore.dev>
References: <590221@nixpkgs.nixlore.dev> <590221.rc4624446510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590221#discussion_r4630183200
X-GitHub-Login: ThinkChaos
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

Agreed, off by default is closer to upstream AFAICT.
