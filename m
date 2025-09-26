From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.52.1 -> 1.54.1
Date: Fri, 26 Sep 2025 00:37:18 +0000
Message-ID: <446121.rc2380598419@nixpkgs.nixlore.dev>
In-Reply-To: <446121.rc2380468568@nixpkgs.nixlore.dev>
References: <446121@nixpkgs.nixlore.dev> <446121.rc2380468568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446121#discussion_r2380598419
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -167,6 +167,18 @@ in
>          '';
>        };
>  
> +      nbft = mkOption {

Yeah, this doesn't really look fleshed out. We don't have any networkmanager support in initrd, so I'm not sure where this is going.

Also people can already override the package to enable nvme support, if it turns out to be a big closure size increase and we need to keep it opt-in.
