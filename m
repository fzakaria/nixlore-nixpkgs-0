From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Mon, 30 Mar 2026 18:58:35 +0000
Message-ID: <501463.rc3011629643@nixpkgs.nixlore.dev>
In-Reply-To: <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev> <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#discussion_r3011629643
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -131,6 +170,17 @@ in
> [...]
>      };
>  
> +    webuiPasswordFile = mkOption {
> +      type = nullOr path;
> +      default = null;
> +      description = ''
> +        Path to a file containing the plaintext WebUI password.
> +        The password will be hashed using PBKDF2-HMAC-SHA512 and

iirc qbit source had at some point explained / justified the use of the ( to me seemingly ) uncommon format. If anyone happens to know what I'm on about and can find it, it may be helpful to link here.
I looked around but couldn't find it :/
