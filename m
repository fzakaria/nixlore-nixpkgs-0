From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: drop
Date: Sun, 30 Aug 2026 08:36:29 +0000
Message-ID: <557875.rc3888889760@nixpkgs.nixlore.dev>
In-Reply-To: <557875.patch.804057e2a80e@nixpkgs.nixlore.dev>
References: <557875@nixpkgs.nixlore.dev> <557875.patch.804057e2a80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557875#discussion_r3888889760
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1110,6 +1110,7 @@ mapAliases {
>    haxe_4_0 = throw "'haxe_4_0' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
>    haxe_4_1 = throw "'haxe_4_1' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
>    haxor-news = throw "'haxor-news' has been removed as it is unmaintained"; # Added 2026-06-16
> +  hdhomerun-config-gui = throw "'hdhomerun-config-gui' has been removed as its support was discontinued: https://forum.silicondust.com/forum/viewtopic.php?p=399766#p399766"; # Addrd 2026-08-30

```suggestion
  hdhomerun-config-gui = throw "'hdhomerun-config-gui' has been removed as its support was discontinued: https://forum.silicondust.com/forum/viewtopic.php?p=399766#p399766"; # Added 2026-08-30
```
