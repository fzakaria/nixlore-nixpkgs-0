From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Sun, 11 Jan 2026 20:25:11 +0000
Message-ID: <475728.rc2680217035@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2680199103@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2680199103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2680217035
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +  qt6,
> +  gtk3,
> +  gobject-introspection,
> +}:
> +
> +let
> +  libptrscanBinary = fetchzip {
> +    url = "https://github.com/kekeimiku/PointerSearcher-X/releases/download/v0.7.4-dylib/libptrscan_pince-x86_64-unknown-linux-gnu.tar.gz";

No it's not... the upstream install script is a bit of a mess, they "fixed" it by only supporting AppImage. I would just use that but Nix doesn't like _other_ standards...
