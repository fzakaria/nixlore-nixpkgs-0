From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 22 Dec 2025 12:18:23 +0000
Message-ID: <470248.rc2639694316@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.40f2d0b242fd@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.40f2d0b242fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2639694316
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/default.nix b/nixos/modules/virtualisation/nspawn-container/run-nspawn/default.nix
> @@ -0,0 +1,6 @@
> +{ python3Packages, systemd }:
> +
> +python3Packages.callPackage ./package.nix {
> +  # We want `pkgs.systemd`, *not* `python3Packages.system`.

Nit: `python3Packages.systemd` ;-)
