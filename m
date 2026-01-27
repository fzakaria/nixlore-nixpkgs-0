From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swi-prolog: 9.2.9 -> 10.0.2
Date: Tue, 27 Jan 2026 14:10:52 +0000
Message-ID: <484079.rc2732199489@nixpkgs.nixlore.dev>
In-Reply-To: <484079.patch.129cc6fc18ad@nixpkgs.nixlore.dev>
References: <484079@nixpkgs.nixlore.dev> <484079.patch.129cc6fc18ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484079#discussion_r2732199489
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swi-prolog/package.nix b/pkgs/by-name/sw/swi-prolog/package.nix
> @@ -10,7 +10,6 @@
>    openssl,
>    gmp,
>    gperftools,
> -  readline,

Why remove readline? As far as I know, while swi-prolog does support a different line edit mode now, readline support is still there and having the dependency allows both styles to work.
