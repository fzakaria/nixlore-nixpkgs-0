From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20
Date: Fri, 17 Apr 2026 05:30:20 +0000
Message-ID: <507234.rc3098083664@nixpkgs.nixlore.dev>
In-Reply-To: <507234.patch.a97b34cda009@nixpkgs.nixlore.dev>
References: <507234@nixpkgs.nixlore.dev> <507234.patch.a97b34cda009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507234#discussion_r3098083664
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
> @@ -17,48 +17,34 @@
>    libGLU,
>    alsa-lib,
>    fontconfig,
> +  wayland,
> +  wayland-scanner,

```suggestion
  wayland-scanner,
  libdecor,
```
