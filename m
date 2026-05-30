From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vintagestory:_1.22.2_=E2=86=92_1.22.3?=
Date: Sat, 30 May 2026 14:59:46 +0000
Message-ID: <525965.rc3328903992@nixpkgs.nixlore.dev>
In-Reply-To: <525965.patch.67cb8deea1a6@nixpkgs.nixlore.dev>
References: <525965@nixpkgs.nixlore.dev> <525965.patch.67cb8deea1a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525965#discussion_r3328903992
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -20,18 +20,16 @@
>    wayland ? null,
>    libxkbcommon ? null,
>  }:
> -
>  assert x11Support || waylandSupport;
>  assert waylandSupport -> wayland != null;
>  assert waylandSupport -> libxkbcommon != null;
> -

These are unrelated formatting changes.
