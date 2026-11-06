From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: sync configuration with upstream example
Date: Fri, 06 Nov 2026 12:25:53 +0000
Message-ID: <583970.rc4492382032@nixpkgs.nixlore.dev>
In-Reply-To: <583970.patch.0c2a5544281c@nixpkgs.nixlore.dev>
References: <583970@nixpkgs.nixlore.dev> <583970.patch.0c2a5544281c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583970#discussion_r4492382032
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -116,28 +118,44 @@ in
> [...]
> -
> -      # Listening port for incoming peer traffic (fixed; you can also randomize it)
> +      #############################################################################
> +      # A minimal rTorrent configuration that provides the basic features
> +      # you want to have in addition to the built-in defaults.
> +      #
> +      # See https://github.com/rakshasa/rtorrent/wiki/CONFIG-Template
> +      # for an up-to-date version.

```suggestion
      # See https://github.com/rakshasa/rtorrent/wiki/CONFIG-Template
      # for an up-to-date reference.
```
