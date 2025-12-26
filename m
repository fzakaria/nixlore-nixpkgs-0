From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd-notification: 0.9.2 -> 0.9.3
Date: Fri, 26 Dec 2025 13:48:14 +0000
Message-ID: <474099.rc2648267566@nixpkgs.nixlore.dev>
In-Reply-To: <474099.patch.c6b308f4441a@nixpkgs.nixlore.dev>
References: <474099@nixpkgs.nixlore.dev> <474099.patch.c6b308f4441a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474099#discussion_r2648267566
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpd-notification/package.nix b/pkgs/by-name/mp/mpd-notification/package.nix
> @@ -14,13 +14,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mpd-notification";
> -  version = "0.9.2";
> +  version = "0.9.3";

Diff: https://github.com/eworm-de/mpd-notification/compare/0.9.2...0.9.3

Looks like it adds a new optional dependency `libmagic` (`file` package)
