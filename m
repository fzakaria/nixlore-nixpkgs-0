From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpris-discord-rpc: rename to music-discord-rpc
Date: Sun, 14 Sep 2025 13:33:39 +0000
Message-ID: <442666.rc2347334267@nixpkgs.nixlore.dev>
In-Reply-To: <442666.rc2346870658@nixpkgs.nixlore.dev>
References: <442666@nixpkgs.nixlore.dev> <442666.rc2346870658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442666#discussion_r2347334267
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1656,6 +1656,7 @@ mapAliases {
>    mpdWithFeatures = lib.warnOnInstantiate "mpdWithFeatures has been replaced by mpd.override" mpd.override; # Added 2025-08-08
>    mpdevil = plattenalbum; # Added 2024-05-22
>    mpg321 = throw "'mpg321' has been removed due to it being unmaintained by upstream. Consider using mpg123 instead."; # Added 2024-05-10
> +  mpris-discord-rpc = throw "'mpris-discord-rpc' has been renamed to 'music-discord-rpc'."; # Added 2025-09-13

I don't think it makes sense to keep an alias around, since mpris-discord-rpc no longer exists. I just added this to notify users that it got renamed.
