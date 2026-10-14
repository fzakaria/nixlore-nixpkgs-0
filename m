From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somewm, nixos/somewm: init
Date: Wed, 14 Oct 2026 04:10:08 +0000
Message-ID: <573086.rc4266678596@nixpkgs.nixlore.dev>
In-Reply-To: <573086.patch.feee2486dc03@nixpkgs.nixlore.dev>
References: <573086@nixpkgs.nixlore.dev> <573086.patch.feee2486dc03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573086#discussion_r4266678596
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somewm/package.nix b/pkgs/by-name/so/somewm/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    luajit
> +    luaEnv
> +    pam
> +    pango
> +    wayland
> +    wayland-protocols
> +    wlroots_0_20
> +    xwayland

some window managers make xwayland an optional thing (on by default) (ie: mangowm). Maybe consider doing that here?

https://github.com/NixOS/nixpkgs/blob/7fd4004d0511991fff3a0524856a9be09e28c5f0/pkgs/by-name/ma/mango/package.nix#L19

So the user has an easy way of disabling it if needed. But I guess this depends on whether the meson file even exposes the option to disable it.
