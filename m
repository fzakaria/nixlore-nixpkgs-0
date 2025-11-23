From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {pev,readpe}: pev 0-unstable-2020-05-23 -> readpe 0.85.1
Date: Sun, 23 Nov 2025 03:55:15 +0000
Message-ID: <455657.rc2553753283@nixpkgs.nixlore.dev>
In-Reply-To: <455657.patch.f5193f22702c@nixpkgs.nixlore.dev>
References: <455657@nixpkgs.nixlore.dev> <455657.patch.f5193f22702c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455657#discussion_r2553753283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readpe/package.nix b/pkgs/by-name/re/readpe/package.nix
> @@ -4,16 +4,18 @@
> [...]
> +let
> +  version = "0.85.1";
> +in
>  stdenv.mkDerivation {
> -  pname = "pev";
> -  version = "0-unstable-2020-05-23";
> +  pname = "readpe";
> +  inherit version;

```suggestion
  version = "0.85.1";
```
