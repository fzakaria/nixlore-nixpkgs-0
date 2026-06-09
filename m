From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nixos/hardware.fw-fanctrl + package fw-fanctrl
Date: Tue, 09 Jun 2026 01:14:31 +0000
Message-ID: <526318.rc3377257328@nixpkgs.nixlore.dev>
In-Reply-To: <526318.patch.bd19c24461a5@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev> <526318.patch.bd19c24461a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318#discussion_r3377257328
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -95,34 +127,43 @@ in
> [...]
>          };
>          wantedBy = [ "multi-user.target" ];
>        };
>  
> -      # Create suspend config
> -      environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
> -        "${cfg.package}/share/fw-fanctrl/fw-fanctrl-suspend";
> +      fw-fanctrl-sleep = {

upstream call this fw-fanctrl-suspend
