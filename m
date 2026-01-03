From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] various: move qt6 applications to by-name (easy cases)
Date: Sat, 03 Jan 2026 14:25:23 +0000
Message-ID: <476463.rc2658949075@nixpkgs.nixlore.dev>
In-Reply-To: <476463.rc2658766009@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev> <476463.rc2658766009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463#discussion_r2658949075
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1735,6 +1736,7 @@ mapAliases {
>    win-virtio = throw "'win-virtio' has been renamed to/replaced by 'virtio-win'"; # Converted to throw 2025-10-27
>    wineWayland = throw "'wineWayland' has been renamed to/replaced by 'wine-wayland'"; # Converted to throw 2025-10-27
>    winhelpcgi = throw "'winhelpcgi' has been removed as it was unmaintained upstream and broken with GCC 14"; # Added 2025-06-14
> +  wireshark-qt = throw "'wireshark-qt' has been renamed to/replaced by 'wireshark'"; # Added 2026-01-03

this is just an alias, should we keep it?
