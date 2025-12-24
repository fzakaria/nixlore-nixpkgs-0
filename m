From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: add setting openFirewall
Date: Wed, 24 Dec 2025 08:43:34 +0000
Message-ID: <464984.rc2645150966@nixpkgs.nixlore.dev>
In-Reply-To: <464984.patch.48f5eed15a43@nixpkgs.nixlore.dev>
References: <464984@nixpkgs.nixlore.dev> <464984.patch.48f5eed15a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464984#discussion_r2645150966
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -229,6 +229,14 @@ in
>          '';
>        };
>  
> +      openFirewall = lib.mkOption {

`port` should also be made explicit in an option, since some users may configure via config file otherwise.
