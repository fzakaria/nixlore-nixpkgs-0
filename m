From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rofi: 1.7.9.1 -> 2.0.0
Date: Sun, 07 Sep 2025 10:31:57 +0000
Message-ID: <440189.rc2328620228@nixpkgs.nixlore.dev>
In-Reply-To: <440189.rc2328364004@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev> <440189.rc2328364004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189#discussion_r2328620228
X-GitHub-Login: SchweGELBin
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

I've used [this](https://github.com/davatorium/rofi/blob/2.0.0/INSTALL.md) as a guide.

> Be default rofi builds with both backends (x11 and wayland) if available on the system. If no backend is found, it will give an error. You can force the build system to disable the [wayland](https://github.com/davatorium/rofi/blob/2.0.0/INSTALL.md#disable-wayland-support) or [x11](https://github.com/davatorium/rofi/blob/2.0.0/INSTALL.md#disable-x11-support) backend.

This is the reason, why I included both options. The user can disable a backend or leave the default options that support both backends.
