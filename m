From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Sun, 23 Aug 2026 03:23:00 +0000
Message-ID: <530025.rc3837608199@nixpkgs.nixlore.dev>
In-Reply-To: <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3837608199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1146,6 +1146,7 @@ in
>    netbox-upgrade = runTest ./web-apps/netbox-upgrade.nix;
>    netbox_4_4 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_4; };
>    netbox_4_5 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_5; };
> +  netbox_4_6 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_6; };

We should migrate to runTest but something for another PR.
