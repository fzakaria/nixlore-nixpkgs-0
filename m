From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Mon, 30 Mar 2026 19:35:51 +0000
Message-ID: <501463.rc3011801850@nixpkgs.nixlore.dev>
In-Reply-To: <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev> <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#discussion_r3011801850
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -167,16 +217,19 @@ in
> [...]
> +        '';
> +
>          serviceConfig = {
>            Type = "simple";
>            User = cfg.user;
>            Group = cfg.group;
>  
> -          # the config file has to be writable, so we have to do this weird dance

unless I've missed something, this comment seems helpful still, just needs moved.
