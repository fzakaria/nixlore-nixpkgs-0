From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Tue, 05 May 2026 13:55:55 +0000
Message-ID: <513691.rc3188983396@nixpkgs.nixlore.dev>
In-Reply-To: <513691.patch.59ac5638f006@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.patch.59ac5638f006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3188983396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kio-extras-kf5/default.nix b/pkgs/kde/misc/kio-extras-kf5/default.nix
> @@ -25,43 +27,47 @@ stdenv.mkDerivation rec {
> [...]
> +      kdnssd
> +      kdoctools
> +      kdsoap
> +      kguiaddons
> +      ki18n
> +      kio
> +      # libkexiv2
> +      # phonon

```suggestion
```
