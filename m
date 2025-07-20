From: "moonsn" <moonsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tailscale-derper: add enableNginx option to make nginx optional
Date: Sun, 20 Jul 2025 15:28:42 +0000
Message-ID: <425734.rc2217862291@nixpkgs.nixlore.dev>
In-Reply-To: <425734.rc2217252863@nixpkgs.nixlore.dev>
References: <425734@nixpkgs.nixlore.dev> <425734.rc2217252863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425734#discussion_r2217862291
X-GitHub-Login: moonsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-derper.nix b/nixos/modules/services/networking/tailscale-derper.nix
> @@ -20,6 +20,15 @@ in
>          description = "Domain name under which the derper server is reachable.";
>        };
>  
> +      enableNginx = lib.mkOption {

nice, search "Nginx" in search.nixos.org and get lot of "configureXXX", so "configureNginx" is beter in our PR.

i renamed it. thanks!
