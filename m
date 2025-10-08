From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: move home directory creation to systemd-tmpfiles
Date: Wed, 08 Oct 2025 12:12:02 +0000
Message-ID: <449251.rc2413651583@nixpkgs.nixlore.dev>
In-Reply-To: <449251.rc2413277628@nixpkgs.nixlore.dev>
References: <449251@nixpkgs.nixlore.dev> <449251.rc2413277628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449251#discussion_r2413651583
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -893,6 +891,18 @@ in
>          else
>            ""; # keep around for backwards compatibility
>  
> +      systemd.tmpfiles.settings."10-nixos-homedirs" =
> +        lib.mapAttrs'

I don't get it, it is pratically the same
