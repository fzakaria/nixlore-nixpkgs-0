From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix "ignoring duplicate name" errors
Date: Sat, 22 Aug 2026 06:32:14 +0000
Message-ID: <549241.rc3835389813@nixpkgs.nixlore.dev>
In-Reply-To: <549241.patch.d71443d19c9c@nixpkgs.nixlore.dev>
References: <549241@nixpkgs.nixlore.dev> <549241.patch.d71443d19c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549241#discussion_r3835389813
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -147,7 +142,7 @@ in
>  
>        services.dbus.packages = [
>          cfg.dbusPackage
> -        config.system.path
> +        config.systemd.package

This should be done in the systemd module.
