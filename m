From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libomxil-bellagio: remove
Date: Sat, 07 Nov 2026 16:58:35 +0000
Message-ID: <584531.rc4502877693@nixpkgs.nixlore.dev>
In-Reply-To: <584531.rc4502752825@nixpkgs.nixlore.dev>
References: <584531@nixpkgs.nixlore.dev> <584531.rc4502752825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584531#discussion_r4502877693
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1485,6 +1485,7 @@ mapAliases {
>    libmp3splt = throw "'libmp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
>    libmusicbrainz3 = throw "libmusicbrainz3 has been removed as it was obsolete and unused"; # Added 2025-09-16
>    libmusicbrainz5 = libmusicbrainz; # Added 2025-09-16
> +  libomxil-bellagio = throw "'libomxil-bellagio' has been removed, as it has been unmaintained upstream for over 15 years and was dropped by Debian 13"; # Added 2026-11-07

fixed it.

btw, to prevent this for future PRs of mine, I added a guard script to my ai harness that checks if the package ist outdated (upstream without commits for >3 years) to catch this ahead of time before opening a PR :)
