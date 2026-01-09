From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Fri, 09 Jan 2026 09:41:28 +0000
Message-ID: <477800.rc2675504145@nixpkgs.nixlore.dev>
In-Reply-To: <477800.rc2673412600@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.rc2673412600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2675504145
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -104,6 +104,8 @@ in
>  
>    config = mkIf cfg.enable (mkMerge [
>      {
> +      system.switch.inhibitors.dbus-implementation = cfg.implementation;

Sure, I'll do that tonight.
