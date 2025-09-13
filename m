From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpris-discord-rpc: rename to music-discord-rpc
Date: Sat, 13 Sep 2025 17:51:41 +0000
Message-ID: <442666.rc2346870658@nixpkgs.nixlore.dev>
In-Reply-To: <442666.patch.68e9cb5c163f@nixpkgs.nixlore.dev>
References: <442666@nixpkgs.nixlore.dev> <442666.patch.68e9cb5c163f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442666#discussion_r2346870658
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1656,6 +1656,7 @@ mapAliases {
>    mpdWithFeatures = lib.warnOnInstantiate "mpdWithFeatures has been replaced by mpd.override" mpd.override; # Added 2025-08-08
>    mpdevil = plattenalbum; # Added 2024-05-22
>    mpg321 = throw "'mpg321' has been removed due to it being unmaintained by upstream. Consider using mpg123 instead."; # Added 2024-05-10
> +  mpris-discord-rpc = throw "'mpris-discord-rpc' has been renamed to 'music-discord-rpc'."; # Added 2025-09-13

it is an alias, so you can make it `mpris-discord-rpc = music-discord-rpc;`
