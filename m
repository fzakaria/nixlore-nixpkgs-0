From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: 0-unstable-2026-01-17 -> 0.5.0
Date: Mon, 18 May 2026 17:12:22 +0000
Message-ID: <490007.rc3260712101@nixpkgs.nixlore.dev>
In-Reply-To: <490007.patch.7012c598a0be@nixpkgs.nixlore.dev>
References: <490007@nixpkgs.nixlore.dev> <490007.patch.7012c598a0be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490007#discussion_r3260712101
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selfci/package.nix b/pkgs/by-name/se/selfci/package.nix
> @@ -9,24 +9,21 @@
> [...]
> +  version = "0.5.0";
>  
> -  src = fetchgit {
> -    url = "https://radicle.dpc.pw/z2tDzYbAXxTQEKTGFVwiJPajkbeDU.git";
> -    rev = "83e693dada851ce0da32713869d3da02c52ed257";
> -    hash = "sha256-f0BfHvIQnhhiPie3a+9MeEGzZ+/KcgrbKBneu8Jo+xs=";
> -  };
> +  cargoHash = "sha256-zgDbf0po0YJCRo4GyVce2YSzoFjBTWsKX86/aH3uZlY=";

Could we put please `cargoHash` below `src`? It is very uncommon to put it before `src` and putting it below implies that the latter depends on the former...
