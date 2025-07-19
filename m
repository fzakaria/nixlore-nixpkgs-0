From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tailscale-derper: add enableNginx option to make nginx optional
Date: Sat, 19 Jul 2025 09:19:14 +0000
Message-ID: <425734.rc2217252863@nixpkgs.nixlore.dev>
In-Reply-To: <425734.patch.32a9e49f637f@nixpkgs.nixlore.dev>
References: <425734@nixpkgs.nixlore.dev> <425734.patch.32a9e49f637f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425734#discussion_r2217252863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-derper.nix b/nixos/modules/services/networking/tailscale-derper.nix
> @@ -20,6 +20,15 @@ in
>          description = "Domain name under which the derper server is reachable.";
>        };
>  
> +      enableNginx = lib.mkOption {

We should probably name this option configureNginx to be less ambiguous
