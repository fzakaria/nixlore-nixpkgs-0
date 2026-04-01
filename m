From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Wed, 01 Apr 2026 15:42:30 +0000
Message-ID: <480196.rc3022946269@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3022946269
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2077,6 +2077,7 @@ mapAliases {
>    welkin = throw "welkin was removed as it is unmaintained upstream"; # Added 2026-01-01
>    whalebird = throw "'whalebird' has been removed because it was using an EOL electron version"; # Added 2026-03-20
>    whatsapp-for-linux = throw "'whatsapp-for-linux' has been renamed to/replaced by 'wasistlos'"; # Converted to throw 2025-10-27
> +  whatsie = throw "'whatsie' has been removed as it was built around vulnerable qt5 webengine. The qt6 update is not yet complete."; # Added 2026-02-10

Seems complete now: https://github.com/keshavbhatt/whatsie/pull/294

Might just need a bump to [5.0.0](https://github.com/keshavbhatt/whatsie/releases/tag/v5.0.0).
