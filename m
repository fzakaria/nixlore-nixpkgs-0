From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: add exportOnShutdown option, set in installer
Date: Thu, 19 Nov 2026 04:59:34 +0000
Message-ID: <590221.rc4624518232@nixpkgs.nixlore.dev>
In-Reply-To: <590221.rc4624446510@nixpkgs.nixlore.dev>
References: <590221@nixpkgs.nixlore.dev> <590221.rc4624446510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590221#discussion_r4624518232
X-GitHub-Login: amarshall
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

Yea I think that’s fine. Last time I looked into this some months ago I didn’t find any general recommendation from upstream to do it, nor any other distros doing it by default from what I remember.
