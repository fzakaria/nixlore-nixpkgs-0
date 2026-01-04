From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs: 0.18 -> 0.19
Date: Sun, 04 Jan 2026 01:51:20 +0000
Message-ID: <476704.rc2659260052@nixpkgs.nixlore.dev>
In-Reply-To: <476704.patch.514ae4ea8e12@nixpkgs.nixlore.dev>
References: <476704@nixpkgs.nixlore.dev> <476704.patch.514ae4ea8e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476704#discussion_r2659260052
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-user-dirs/package.nix b/pkgs/by-name/xd/xdg-user-dirs/package.nix
> @@ -1,49 +1,51 @@
> [...]
>    docbook_xml_dtd_43,
>    gettext,
> -  makeWrapper,
> +  libiconv,
> +  libintl,
> +  libxslt,
> +  meson,
> +  ninja,

Cleanup: we can add meson and ninja in place of `autoreconfHook` in the diff to make it cleaner.
