From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Tue, 20 Jan 2026 23:05:12 +0000
Message-ID: <475728.rc2710379194@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2706467637@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2706467637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2710379194
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +  gdb,
> +  qt6,
> +  gtk3,
> +  gobject-introspection,
> +}:
> +
> +let
> +  libptrscan = rustPlatform.buildRustPackage {

I'll look into how to package this better, thanks for you comment.

This lib is not updated, and I doubt it will be again.

On top of that, it is also a branch specifically made for PINCE, so I don't see much point in this.

I will however, take on board your feedback in the spirit of improving this package.
