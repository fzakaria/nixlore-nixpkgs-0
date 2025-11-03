From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-discovery: init
Date: Mon, 03 Nov 2025 12:28:07 +0000
Message-ID: <457179.rc2486318558@nixpkgs.nixlore.dev>
In-Reply-To: <457179.patch.0dc0436f7f6d@nixpkgs.nixlore.dev>
References: <457179@nixpkgs.nixlore.dev> <457179.patch.0dc0436f7f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457179#discussion_r2486318558
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-discovery.nix b/nixos/modules/services/networking/syncthing-discovery.nix
> @@ -0,0 +1,95 @@
> [...]
> +{
> +  options.services.syncthing.discovery = {
> +    enable = mkEnableOption "Syncthing discovery service";
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = "";
> +      example = "1.2.3.4";

since there is a default port, maybe do `127.0.0.1` here?
