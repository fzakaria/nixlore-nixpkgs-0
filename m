From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs: 0.18 -> 0.19
Date: Sun, 04 Jan 2026 15:32:20 +0000
Message-ID: <476704.rc2659743168@nixpkgs.nixlore.dev>
In-Reply-To: <476704.rc2659259147@nixpkgs.nixlore.dev>
References: <476704@nixpkgs.nixlore.dev> <476704.rc2659259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476704#discussion_r2659743168
X-GitHub-Login: limwa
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

I've changed it to `makeBinaryWrapper`
