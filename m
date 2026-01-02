From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] send: use nodejs_20 to build package
Date: Fri, 02 Jan 2026 14:57:37 +0000
Message-ID: <476247.rc2657859715@nixpkgs.nixlore.dev>
In-Reply-To: <476247.rc2657850322@nixpkgs.nixlore.dev>
References: <476247@nixpkgs.nixlore.dev> <476247.rc2657850322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476247#discussion_r2657859715
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/send/package.nix b/pkgs/by-name/se/send/package.nix
> @@ -17,6 +17,8 @@ buildNpmPackage rec {
>      hash = "sha256-tfntox8Sw3xzlCOJgY/LThThm+mptYY5BquYDjzHonQ=";
>    };
>  
> +  nodejs = nodejs_20;

Oh I got that you just used the nodejs_20 below. Then I think it's LGTM.
