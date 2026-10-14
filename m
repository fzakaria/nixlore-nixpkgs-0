From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/labwc: add withUWSM setting
Date: Wed, 14 Oct 2026 14:20:24 +0000
Message-ID: <574018.rc4272001909@nixpkgs.nixlore.dev>
In-Reply-To: <574018.rc4271996744@nixpkgs.nixlore.dev>
References: <574018@nixpkgs.nixlore.dev> <574018.rc4271996744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574018#discussion_r4272001909
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/labwc.nix b/nixos/modules/programs/wayland/labwc.nix
> @@ -14,6 +14,17 @@ in
> [...]
>      package = lib.mkPackageOption pkgs "labwc" { };
> +
> +    withUWSM = lib.mkEnableOption null // {
> +      default = false;
> +      example = true;
> +      description = ''
> +        Launch labwc with the UWSM (Universal Wayland Session Manager) session manager.
> +        This has improved systemd support and is recommended for most users.

Nice addition overall though
