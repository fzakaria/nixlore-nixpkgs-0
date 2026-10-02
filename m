From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.customisation: fix typo in docs
Date: Fri, 02 Oct 2026 00:24:55 +0000
Message-ID: <568696.rc4161786169@nixpkgs.nixlore.dev>
In-Reply-To: <568696.patch.a7b62128a1ae@nixpkgs.nixlore.dev>
References: <568696@nixpkgs.nixlore.dev> <568696.patch.a7b62128a1ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568696#discussion_r4161786169
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -87,7 +87,7 @@ rec {
>      mySed = overrideDerivation pkgs.gnused (oldAttrs: {
>        name = "sed-4.2.2-pre";
>        src = fetchurl {
> -        url = ftp://alpha.gnu.org/gnu/sed/sed-4.2.2-pre.tar.bz2;
> +        url = "ftp://alpha.gnu.org/gnu/sed/sed-4.2.2-pre.tar.bz2";

I believe this may not have been a typo, but instead using the [deprecated url-literal syntax](https://nix.dev/manual/nix/2.34/command-ref/conf-file#conf-lint-url-literals).
