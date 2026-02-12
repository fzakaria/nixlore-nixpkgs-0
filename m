From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _7zz: 25.01 -> 26.00, enable asm, _7zip-zstd: init at 25.01-v1.5.7-R4
Date: Thu, 12 Feb 2026 17:16:43 +0000
Message-ID: <489204.rc2800098216@nixpkgs.nixlore.dev>
In-Reply-To: <489204.rc2799774348@nixpkgs.nixlore.dev>
References: <489204@nixpkgs.nixlore.dev> <489204.rc2799774348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489204#discussion_r2800098216
X-GitHub-Login: ccicnce113424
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

The unrar package is already an unfreeRedistributable.
Moreover, the unRAR license allows redistribution, only requiring a declaration not to develop RAR-compatible archiving tools. Refer to DOC/unRarLicense.txt in the 7z source code.
