From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bogofilter: split into bogofilter-db and bogofilter-sqlite; fix bogoupgrade
Date: Sat, 28 Feb 2026 18:31:28 +0000
Message-ID: <486691.rc2867744996@nixpkgs.nixlore.dev>
In-Reply-To: <486691.rc2761136224@nixpkgs.nixlore.dev>
References: <486691@nixpkgs.nixlore.dev> <486691.rc2761136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486691#discussion_r2867744996
X-GitHub-Login: SuperSandro2000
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

I think that is fine, except this

```suggestion
  database ? db,
```
