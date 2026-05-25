From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lgi: Backport fix for GLib 2.88
Date: Mon, 25 May 2026 17:58:31 +0000
Message-ID: <523825.rc3299412880@nixpkgs.nixlore.dev>
In-Reply-To: <523825.patch.79f6dec101e0@nixpkgs.nixlore.dev>
References: <523825@nixpkgs.nixlore.dev> <523825.patch.79f6dec101e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523825#discussion_r3299412880
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -303,13 +303,10 @@ in
> [...]
>  
> -      # https://github.com/lgi-devs/lgi/issues/346
> -      # https://gitlab.archlinux.org/archlinux/packaging/packages/lgi/-/issues/1
> -      (fetchpatch {
> -        name = "glib-2.86.0.patch";
> -        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/lgi/-/raw/05a0c9df75883da235bacd4379b769e7d7713fb9/0001-Use-TypeClass.get-instead-of-.ref.patch";
> -        hash = "sha256-Z1rNv0VzVrK41rV73KiPXq9yLaNxbTOFiSd6eLZyrbY=";
> -      })

question: The lgi issue for the removed patch is still open:

- https://github.com/lgi-devs/lgi/issues/346

Is the issue resolved with the `glib-2.88` patch?
