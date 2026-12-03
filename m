From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basicswap: 0.19.2 -> 0.19.5
Date: Thu, 03 Dec 2026 08:08:14 +0000
Message-ID: <596148.rc4781657558@nixpkgs.nixlore.dev>
In-Reply-To: <596148.rc4775199034@nixpkgs.nixlore.dev>
References: <596148@nixpkgs.nixlore.dev> <596148.rc4775199034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596148#discussion_r4781657558
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
> @@ -50,20 +50,19 @@ let
>        namecoin = namecoind;
>        monero = monero-cli;
>        wownero = wownero;
> -      #TODO: add pivx after it's not broken

This was added before https://github.com/NixOS/nixpkgs/pull/327292. But now pivxd is removed.
