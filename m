From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Wed, 14 Jan 2026 23:27:36 +0000
Message-ID: <480196.rc2692422088@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r2692422088
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1443,6 +1443,7 @@ mapAliases {
>    quicksynergy = throw "'quicksynergy' has been removed due to lack of maintenance upstream. Consider using 'deskflow' instead."; # Added 2025-06-18
>    quictls = throw "'quictls' has been removed. QUIC support is now available in `openssl`.";
>    quorum = throw "'quorum' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-07
> +  qutebrowser-qt5 = throw "'qutebrowser-qt5' has been removed as it dependend on vulnerable and outdated qt5 webengine"; # Added 2026-01-14

Point to `qutebrowser`, I suppose?
