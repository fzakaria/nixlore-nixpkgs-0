From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: drop obsolete Dolphin FHS dependencies
Date: Thu, 26 Nov 2026 19:48:45 +0000
Message-ID: <592469.rc4712815217@nixpkgs.nixlore.dev>
In-Reply-To: <592469.rc4707707156@nixpkgs.nixlore.dev>
References: <592469@nixpkgs.nixlore.dev> <592469.rc4707707156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592469#discussion_r4712815217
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

Regarding the gmp issue, I've fixed it in this commit not to introduce any regressions. Thanks!
