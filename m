From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetty_11: remove
Date: Tue, 04 Aug 2026 11:24:23 +0000
Message-ID: <549103.rc3711862341@nixpkgs.nixlore.dev>
In-Reply-To: <549103.patch.6b920a0f696e@nixpkgs.nixlore.dev>
References: <549103@nixpkgs.nixlore.dev> <549103.patch.6b920a0f696e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549103#discussion_r3711862341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1146,6 +1146,7 @@ mapAliases {
>    jellyfin-media-player = jellyfin-desktop; # Added 2025-12-14
>    jellyseerr = warnAlias "'jellyseerr' has been renamed to 'seerr'" seerr; # Added 2026-03-17
>    jesec-rtorrent = throw "'jesec-rtorrent' has been removed due to lack of maintenance upstream."; # Added 2025-11-20
> +  jetty_11 = throw "'jetty_11' has been removed from nixpkgs as it has reached end of life"; # Added 2026-08-04

```suggestion
  jetty_11 = throw "'jetty_11' has been removed as it has reached end of life. Please migrate to jetty_12."; # Added 2026-08-04
```
