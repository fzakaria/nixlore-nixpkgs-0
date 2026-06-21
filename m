From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shellbar: init at 1.9.0
Date: Sun, 21 Jun 2026 00:55:01 +0000
Message-ID: <533670.rc3447728432@nixpkgs.nixlore.dev>
In-Reply-To: <533670.patch.9b4956d2f728@nixpkgs.nixlore.dev>
References: <533670@nixpkgs.nixlore.dev> <533670.patch.9b4956d2f728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533670#discussion_r3447728432
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shellbar/package.nix b/pkgs/by-name/sh/shellbar/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +, pango
> +, gdk-pixbuf
> +, graphene
> +, harfbuzz
> +, vulkan-headers
> +, vulkan-loader
> +, glib
> +, wrapGAppsHook4

```suggestion
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  ninja,
  pkg-config,
  zig,
  gtk4,
  libadwaita,
  cairo,
  pango,
  gdk-pixbuf,
  graphene,
  harfbuzz,
  vulkan-headers,
  vulkan-loader,
  glib,
  wrapGAppsHook4,
```
