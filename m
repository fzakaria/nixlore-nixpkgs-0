From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: migrate applications/audio to by-name/ part 2
Date: Tue, 21 Oct 2025 13:09:45 +0000
Message-ID: <454032.rc2448194902@nixpkgs.nixlore.dev>
In-Reply-To: <454032.patch.72641301aef9@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev> <454032.patch.72641301aef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032#discussion_r2448194902
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mt32emu-qt/package.nix b/pkgs/by-name/mt/mt32emu-qt/package.nix
> @@ -1,32 +1,30 @@
> [...]
> -  qtmultimedia,
>    withJack ? stdenv.hostPlatform.isUnix,
>    libjack2,
> +  libsForQt5,
>  }:
>  
>  let
>    char2underscore = char: str: lib.replaceStrings [ char ] [ "_" ] str;

This helper seems to be unused now.
