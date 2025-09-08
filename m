From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Mon, 08 Sep 2025 17:20:18 +0000
Message-ID: <427615.rc2330872794@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2330179915@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2330179915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2330872794
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/dictd-db.nix b/pkgs/servers/dict/dictd-db.nix
> @@ -120,4 +120,5 @@ rec {
>    };
>    wordnet = callPackage ./dictd-wordnet.nix { };
>    wiktionary = callPackage ./wiktionary { };
> +  gcide = callPackage ./gcide { };

I'm guessing alphabetically sorted based on path, not name, and if this guess be correct then ya can expect this change to be in the next force-push :-)
