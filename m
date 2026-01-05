From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 05 Jan 2026 10:11:28 +0000
Message-ID: <470248.rc2660970703@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2616818032@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2616818032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2660970703
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +        Path to a directory for the root filesystem for the container.
> +        The directory will be created on startup if it does not
> +        exist.
> +      '';
> +    };
> +
> +    virtualisation.systemd-nspawn = {
> +      package = lib.mkPackageOption pkgs "systemd" { };

The formatter will collapse consecutive blank lines into one. The way @roberth proposed should not be eliminated.
