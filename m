From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Wed, 17 Sep 2025 21:21:43 +0000
Message-ID: <433154.rc2356818565@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2356695367@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2356695367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2356818565
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -562,7 +562,12 @@ in
>          "${pkgs.glibc}/lib/libnss_files.so.2"
>  
>          # Resolving sysroot symlinks without code exec
> -        "${pkgs.chroot-realpath}/bin/chroot-realpath"
> +        "${config.system.nixos-init.package}/bin/chroot-realpath"

Yeah that's definitely not something I'll do in this PR.
