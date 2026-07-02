From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_=EF=BB=BFmusic-assistant:_2.9.4_->_2.9.6;_go-li?= =?utf-8?q?brespot:_init_at_0.7.4?=
Date: Thu, 02 Jul 2026 16:33:05 +0000
Message-ID: <537811.rc3514655313@nixpkgs.nixlore.dev>
In-Reply-To: <537811.r4619442874@nixpkgs.nixlore.dev>
References: <537811@nixpkgs.nixlore.dev> <537811.r4619442874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537811#discussion_r3514655313
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1232,6 +1232,7 @@ mapAliases {
>    libreoffice-qt6-still = libreoffice-qt-still; # Added 2025-08-30
>    libreoffice-qt6-still-unwrapped = libreoffice-qt-still.unwrapped; # Added 2025-08-30
>    libreoffice-qt6-unwrapped = libreoffice-qt.unwrapped; # Added 2025-08-30
> +  librespot-ma = throw "'librespot-ma' has been removed because music-assistant switched to go-librespot"; # Added 2026-07-02

`librespot-ma` is still used by `music-assitant` for Spotify. It's Spotify Connect that was migrated to `go-librespot`

https://github.com/music-assistant/server/pull/4384

https://github.com/music-assistant/server/tree/2.9.5/music_assistant/providers/spotify/bin
