From: "cdegroot" <cdegroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: replace lvm2 binary paths
Date: Mon, 06 Oct 2025 22:46:37 +0000
Message-ID: <449150.rc2408896978@nixpkgs.nixlore.dev>
In-Reply-To: <449150.rc2407362693@nixpkgs.nixlore.dev>
References: <449150@nixpkgs.nixlore.dev> <449150.rc2407362693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449150#discussion_r2408896978
X-GitHub-Login: cdegroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
> @@ -135,6 +140,22 @@ stdenv.mkDerivation rec {
>        zfs = "${zfs}/bin/zfs";
>        zpool = "${zfs}/bin/zpool";
>      })
> +  ]
> +  ++ lib.optionals enableLvm2 [

Not sure what "existing pattern" means here; I followed what is used for enableZfs as this is exactly the same.
