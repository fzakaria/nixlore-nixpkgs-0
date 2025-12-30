From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Tue, 30 Dec 2025 11:26:28 +0000
Message-ID: <473282.rc2652805725@nixpkgs.nixlore.dev>
In-Reply-To: <473282.rc2652509993@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev> <473282.rc2652509993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#discussion_r2652805725
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -174,6 +174,10 @@ in
>          permissions = "u+rx,g+rx,o-rx";
>        };
>  
> +      system.switch.inhibitors = [
> +        cfg.dbusPackage

Okay yeh that is a nice improvement.
