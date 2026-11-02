From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Mon, 02 Nov 2026 08:15:24 +0000
Message-ID: <524420.rc4440137750@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4435913549@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4435913549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4440137750
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,356 @@
> [...]
> +in
> +{
> +  options.services.pelican-panel = {
> +    enable = mkEnableOption "Pelican Panel";
> +    enableTraefik = mkEnableOption "Traefik reverse proxy configuration for Pelican";
> +
> +    package = mkPackageOption pkgs "pelican-panel" { };
> +

Also, I don't think it needs to be the same as from `services.pelican-wings.dataDir`...?
