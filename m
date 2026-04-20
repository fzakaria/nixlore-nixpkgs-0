From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Mon, 20 Apr 2026 12:42:03 +0000
Message-ID: <499230.rc3110688259@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3105926756@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3105926756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3110688259
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pdudaemon.nix b/nixos/modules/services/hardware/pdudaemon.nix
> @@ -0,0 +1,144 @@
> [...]
> +  lib,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.pdudaemon;
> +  configFile = pkgs.writeText "pdudaemon.conf" (
> +    lib.generators.toJSON { } {

It could be, I think it looks cleaner if it is nix and not json.
Is it mandatory for it to become json? If not, I'd rather leave it like this.
