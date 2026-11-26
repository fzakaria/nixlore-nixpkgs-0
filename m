From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: drop obsolete Dolphin FHS dependencies
Date: Thu, 26 Nov 2026 19:47:35 +0000
Message-ID: <592469.rc4712807524@nixpkgs.nixlore.dev>
In-Reply-To: <592469.rc4707707156@nixpkgs.nixlore.dev>
References: <592469@nixpkgs.nixlore.dev> <592469.rc4707707156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592469#discussion_r4712807524
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
> @@ -96,24 +96,6 @@ buildFHSEnv {
> [...]
> -      mbedtls
> -      lzo
> -      sfml
> -      gsm
> -      wavpack
> -      orc
> -      nettle
> -      gmp

Thanks a lot for looking into this. I think that it's better to fix Snes9x in a future commit along any other fixes needed for the other launchers. This commit was mainly for the Dolphin fixes and the removal of ffmpeg_6 since that is a security issue.
