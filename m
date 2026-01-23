From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Fri, 23 Jan 2026 21:47:54 +0000
Message-ID: <482695.rc2722957506@nixpkgs.nixlore.dev>
In-Reply-To: <482695.patch.0a601a67d729@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.patch.0a601a67d729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2722957506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/pinnacle.nix b/nixos/modules/programs/wayland/pinnacle.nix
> @@ -0,0 +1,63 @@
> [...]
> +      enable xdg-portals for pinnacle
> +    '';
> +    withUWSM = mkEnableOption ''
> +      manage the pinnacle session with [UWSM](https://github.com/Vladimir-csp/uwsm) instead
> +      of independent systemd services and targets.
> +
> +      if you enable this, make sure to disable the systemd option in the home-manager module
> +    '';



Which systemd option?
