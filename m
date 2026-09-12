From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celeste: drop
Date: Sat, 12 Sep 2026 12:17:53 +0000
Message-ID: <562439.rc3996175546@nixpkgs.nixlore.dev>
In-Reply-To: <562439.patch.d5c92e8d69bb@nixpkgs.nixlore.dev>
References: <562439@nixpkgs.nixlore.dev> <562439.patch.d5c92e8d69bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562439#discussion_r3996175546
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -487,6 +486,7 @@ mapAliases {
>    cdparanoiaIII = cdparanoia-iii; # Added 2026-02-08
>    cdwe = throw "'cdwe' has been removed, as it has been unmaintained upstream since June 2023"; # Added 2026-01-01
>    cedille = throw "'cedille' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
> +  celeste = throw "'celeste' has been removed because it was broken and the upstream project was archived"; # added 2026-09-11

 A lot of users will probably be looking for the game. Mentioning something like `If you are looking for the game, use 'celestegame' instead` will avoid confusion.
