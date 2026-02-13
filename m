From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _7zz: 25.01 -> 26.00, enable asm, _7zip-zstd: init at 25.01-v1.5.7-R4
Date: Fri, 13 Feb 2026 09:06:07 +0000
Message-ID: <489204.rc2803086558@nixpkgs.nixlore.dev>
In-Reply-To: <489204.rc2799774348@nixpkgs.nixlore.dev>
References: <489204@nixpkgs.nixlore.dev> <489204.rc2799774348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489204#discussion_r2803086558
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
> @@ -136,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ++
>          # and CPP/7zip/Compress/Rar* are unfree with the unRAR license restriction
>          # the unRAR compression code is disabled by default
> -        lib.optionals enableUnfree [ unfree ];
> +        lib.optionals enableUnfree [ unfreeRedistributable ];

Yes, it's redistributable assuming you agree to the terms. "If you don't agree with terms of the license you must **remove unRAR files** from your **storage devices** and cease to use the utility." My point was I'd not seen that agreement.

If the `unrar` package itself is set `unfreeRedistributable` I'm fine switching it.
