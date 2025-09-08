From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podman: set firewall_backend to system firewall backend
Date: Mon, 08 Sep 2025 20:43:28 +0000
Message-ID: <436296.rc2331335340@nixpkgs.nixlore.dev>
In-Reply-To: <436296.patch.6e6ca4e39622@nixpkgs.nixlore.dev>
References: <436296@nixpkgs.nixlore.dev> <436296.patch.6e6ca4e39622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436296#discussion_r2331335340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
> @@ -45,6 +46,7 @@ let
>        fuse-overlayfs
>        util-linux
>        iptables
> +      nftables

In the other PR we dropped iptables, so I would not add nftables here.
