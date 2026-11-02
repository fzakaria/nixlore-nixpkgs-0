From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Mon, 02 Nov 2026 09:22:28 +0000
Message-ID: <524420.rc4440673801@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4435913549@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4435913549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4440673801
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

> I thought wings and panel need the same base directly as this folder is also mounted inside the game docker. (`/var/lib/pelican/volumes`)

Wings and panel don't even need to be on the same *machine* so I don't see how they would need to use the same directory.
