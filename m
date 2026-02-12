From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: allow passt-based networking
Date: Thu, 12 Feb 2026 09:38:32 +0000
Message-ID: <473249.rc2797802766@nixpkgs.nixlore.dev>
In-Reply-To: <473249.rc2639516161@nixpkgs.nixlore.dev>
References: <473249@nixpkgs.nixlore.dev> <473249.rc2639516161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473249#discussion_r2797802766
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -552,6 +552,7 @@ in
>        path = [
>          cfg.qemu.package
>          pkgs.netcat
> +        pkgs.passt

This comment doesn't apply anymore as I have moved `passt` away from libvirtd to libvirt as per @epetousis's [suggestion](https://github.com/NixOS/nixpkgs/pull/473249#issuecomment-3882091307) (see below).
