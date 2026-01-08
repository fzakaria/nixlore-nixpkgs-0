From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Thu, 08 Jan 2026 18:25:11 +0000
Message-ID: <477800.rc2673412600@nixpkgs.nixlore.dev>
In-Reply-To: <477800.patch.17c832a57430@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.patch.17c832a57430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2673412600
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -104,6 +104,8 @@ in
>  
>    config = mkIf cfg.enable (mkMerge [
>      {
> +      system.switch.inhibitors.dbus-implementation = cfg.implementation;

can this be split into a separate commit?
