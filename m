From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rofi: 1.7.9.1 -> 2.0.0
Date: Sat, 06 Sep 2025 20:59:43 +0000
Message-ID: <440189.rc2328364004@nixpkgs.nixlore.dev>
In-Reply-To: <440189.patch.8e403558be2b@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev> <440189.patch.8e403558be2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189#discussion_r2328364004
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -1,42 +1,48 @@
> [...]
>    meson,
>    ninja,
> -  pkg-config,
> -  libxkbcommon,
> +  pandoc,
>    pango,
> +  pkg-config,
> +  stdenv,

please move `stdenv` & `lib` at the top of the list, those are special and should be the very first items.

The same could be said for the `with*` options (those could be at the start or at the end)
