From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth: refresh
Date: Wed, 22 Oct 2025 16:21:25 +0000
Message-ID: <454358.rc2452645519@nixpkgs.nixlore.dev>
In-Reply-To: <454358.rc2452604306@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev> <454358.rc2452604306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358#discussion_r2452645519
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -200,13 +220,13 @@ in
> [...]
> -      extraBin.plymouth = "${plymouth}/bin/plymouth"; # for the recovery shell
> +      extraBin.plymouth = "${cfg.package}/bin/plymouth"; # for the recovery shell
>        storePaths = [
> -        "${lib.getBin config.boot.initrd.systemd.package}/bin/systemd-tty-ask-password-agent"
> -        "${plymouth}/bin/plymouthd"
> -        "${plymouth}/sbin/plymouthd"
> +        "${getBin config.boot.initrd.systemd.package}/bin/systemd-tty-ask-password-agent"
> +        "${cfg.package}/bin/plymouthd"

can't comment on this, i'm not a Plymouth user, let alone a maintainer
