From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-guest: Limit access to /dev/vboxuser
Date: Tue, 03 Mar 2026 14:02:06 +0000
Message-ID: <470050.rc2878446475@nixpkgs.nixlore.dev>
In-Reply-To: <470050.rc2640863533@nixpkgs.nixlore.dev>
References: <470050@nixpkgs.nixlore.dev> <470050.rc2640863533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470050#discussion_r2878446475
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -131,10 +131,12 @@ in
>            serviceConfig.ExecStart = "@${kernel.virtualboxGuestAdditions}/bin/VBoxService VBoxService --foreground";
>          };
>  
> +        users.groups.vboxuser = { };

@felixsinger ping
