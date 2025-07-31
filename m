From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: allow more things to be disabled
Date: Thu, 31 Jul 2025 07:18:54 +0000
Message-ID: <429695.rc2244558799@nixpkgs.nixlore.dev>
In-Reply-To: <429695.patch.6df45ae2813b@nixpkgs.nixlore.dev>
References: <429695@nixpkgs.nixlore.dev> <429695.patch.6df45ae2813b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429695#discussion_r2244558799
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -80,6 +78,23 @@ in
>          '';
>        };
>  
> +      corePackages = lib.mkOption {
> +        type = lib.types.listOf lib.types.package;
> +        default = corePackages;

This needs `defaultText`
