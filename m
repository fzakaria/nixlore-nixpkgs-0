From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bogofilter: split into bogofilter-db and bogofilter-sqlite; fix bogoupgrade
Date: Tue, 03 Feb 2026 21:45:36 +0000
Message-ID: <486691.rc2761136224@nixpkgs.nixlore.dev>
In-Reply-To: <486691.patch.c1a2de4bdd0f@nixpkgs.nixlore.dev>
References: <486691@nixpkgs.nixlore.dev> <486691.patch.c1a2de4bdd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486691#discussion_r2761136224
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bogofilter/package.nix b/pkgs/by-name/bo/bogofilter/package.nix
> @@ -1,15 +1,19 @@
> [...]
> +  pkgs,
>    stdenv,
>    fetchurl,
>    flex,
> -  db,
>    makeWrapper,
>    pax,
> +  database ? pkgs.db,

Is this the correct way to do this? Or should I take the package by name?
