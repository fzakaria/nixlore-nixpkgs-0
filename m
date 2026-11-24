From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anylinuxfs: init at 0.21.1
Date: Tue, 24 Nov 2026 12:16:00 +0000
Message-ID: <592482.rc4679841398@nixpkgs.nixlore.dev>
In-Reply-To: <592482.patch.d8a6437f07e4@nixpkgs.nixlore.dev>
References: <592482@nixpkgs.nixlore.dev> <592482.patch.d8a6437f07e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592482#discussion_r4679841398
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anylinuxfs/guest-kernel.nix b/pkgs/by-name/an/anylinuxfs/guest-kernel.nix
> @@ -0,0 +1,196 @@
> [...]
> +  linuxManualConfig,
> +  linuxPackagesFor,
> +  squashfs-tools,
> +}:
> +
> +let
> +  version = "6.12.62";
> +  rev = "rev2";

You might want to check if the nix-update script handles such déclaration of version + rev in separate variables. If not, a custom update.sh needs to exist for automatic updates to work
