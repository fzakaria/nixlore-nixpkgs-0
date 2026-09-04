From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: drop
Date: Fri, 04 Sep 2026 05:35:43 +0000
Message-ID: <553788.rc3931176575@nixpkgs.nixlore.dev>
In-Reply-To: <553788.patch.189fac3adbe1@nixpkgs.nixlore.dev>
References: <553788@nixpkgs.nixlore.dev> <553788.patch.189fac3adbe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553788#discussion_r3931176575
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1112,6 +1099,7 @@ mapAliases {
>    hop = throw "'hop' has been removed due to lack of maintenance"; # Added 2025-11-08
>    hors = throw "'hors' has been removed due to being unmaintained upstream"; # Added 2026-05-04
>    hostPlatform = warnAlias "'hostPlatform' has been renamed to/replaced by 'stdenv.hostPlatform'" stdenv.hostPlatform; # Converted to warning 2025-10-28
> +  hpe-lfts = throw "'hpe-ltfs' has been removed due to being unmaintained and no longer offered upstream"; # Added 2026-08-17

Typo: should be `hpe-ltfs`
