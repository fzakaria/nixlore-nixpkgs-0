From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs: 0.18 -> 0.19
Date: Sun, 04 Jan 2026 01:49:14 +0000
Message-ID: <476704.rc2659259147@nixpkgs.nixlore.dev>
In-Reply-To: <476704.patch.514ae4ea8e12@nixpkgs.nixlore.dev>
References: <476704@nixpkgs.nixlore.dev> <476704.patch.514ae4ea8e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476704#discussion_r2659259147
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-user-dirs/package.nix b/pkgs/by-name/xd/xdg-user-dirs/package.nix
> @@ -1,49 +1,51 @@
>  {
>    lib,
>    stdenv,
> -  autoreconfHook,
>    fetchurl,
> -  libxslt,
> +  makeWrapper,

Suggestion: Use `makeBinaryWrapper` instead of `makeWrapper`

Rationale: https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper if we don't need the features of `makeWrapper` we can use the other implementation instead.
