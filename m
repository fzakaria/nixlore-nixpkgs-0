From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Thu, 23 Oct 2025 07:44:03 +0000
Message-ID: <454551.rc2454223212@nixpkgs.nixlore.dev>
In-Reply-To: <454551.rc2454098474@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev> <454551.rc2454098474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#discussion_r2454223212
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -240,6 +240,7 @@
>    ./programs/iay.nix
>    ./programs/iftop.nix
>    ./programs/iio-hyprland.nix
> +  ./programs/iio-niri.nix

Sure thing, it's in `nixos/doc/manual/release-notes/rl-2111.section.md`, should be added under `New Services`, and you can basically put it anywhere in the list and see a neighbouring bullet point for reference. You can put the change in the same commit as the one containing the new module.

I'm not sure there's much more documentation to it, I can only find a link in `CONTRIBUTING.md`
