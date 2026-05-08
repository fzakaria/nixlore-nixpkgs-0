From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: force GDK_BACKEND=x11 to fix unresponsive UI on Wayland
Date: Fri, 08 May 2026 18:33:21 +0000
Message-ID: <509657.rc3210623391@nixpkgs.nixlore.dev>
In-Reply-To: <509657.patch.b66ff3f363c8@nixpkgs.nixlore.dev>
References: <509657@nixpkgs.nixlore.dev> <509657.patch.b66ff3f363c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509657#discussion_r3210623391
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -219,6 +219,7 @@ stdenv.mkDerivation (finalAttrs: {
>          ]
>        }"
>        --set WEBKIT_DISABLE_COMPOSITING_MODE 1
> +      --set GDK_BACKEND x11

FWIW it works quite fine for me except for a few corner cases. I prefer the proper scaling in most cases.

I can see the point being made that it would be a better default experience though.

Could you change this to a `--set-default`?
