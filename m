From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caelestia-shell: init module
Date: Thu, 10 Sep 2026 14:09:02 +0000
Message-ID: <555829.rc3979948727@nixpkgs.nixlore.dev>
In-Reply-To: <555829.rc3876840110@nixpkgs.nixlore.dev>
References: <555829@nixpkgs.nixlore.dev> <555829.rc3876840110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555829#discussion_r3979948727
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/caelestia-shell.nix b/nixos/modules/programs/wayland/caelestia-shell.nix
> @@ -0,0 +1,227 @@
> [...]
> +          material-symbols
> +          rubik
> +          nerd-fonts.caskaydia-cove
> +          nerd-fonts.jetbrains-mono
> +        ];
> +      })
> +
> +      (lib.mkIf cfg.recommendedServices.enable {

Added 'recommendedServices' again
