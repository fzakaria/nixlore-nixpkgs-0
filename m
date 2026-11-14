From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: fix build with libcamera 0.8
Date: Sat, 14 Nov 2026 11:58:20 +0000
Message-ID: <586770.rc4573412714@nixpkgs.nixlore.dev>
In-Reply-To: <586770.patch.24c3abe036cf@nixpkgs.nixlore.dev>
References: <586770@nixpkgs.nixlore.dev> <586770.patch.24c3abe036cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586770#discussion_r4573412714
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
> @@ -118,6 +118,9 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/49ce385c44f4c2882ef0aeac0312e6ae9bc85f8a.patch";
>        hash = "sha256-u8DLe6smodalVn3GwhI9RaDZTw4qZs8+Ylg9lxunMF0=";
>      })
> +
> +    # fix references to symbols renamend in libcamera 0.8

Nit: rename_d
