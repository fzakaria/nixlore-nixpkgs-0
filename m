From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Tue, 28 Jul 2026 12:13:47 +0000
Message-ID: <508608.rc3665384483@nixpkgs.nixlore.dev>
In-Reply-To: <508608.rc3653369863@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.rc3653369863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3665384483
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -58,6 +58,14 @@ let
>        "*" # password unset
>      ]);
>  
> +  # userborn cannot allocate subid ranges at runtime on an immutable /etc,

Yeah, I somehow got convinced that this wouldn't work, but it does. Code and tests updated now.
