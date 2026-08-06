From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olsak-grid: init
Date: Thu, 06 Aug 2026 05:51:31 +0000
Message-ID: <549695.rc3726219827@nixpkgs.nixlore.dev>
In-Reply-To: <549695.patch.e3f148998e80@nixpkgs.nixlore.dev>
References: <549695@nixpkgs.nixlore.dev> <549695.patch.e3f148998e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549695#discussion_r3726219827
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olsak-grid/package.nix b/pkgs/by-name/ol/olsak-grid/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchzip,
> +  stdenv,
> +}:
> +stdenv.mkDerivation {
> +  pname = "olsak-grid";
> +  version = "1.2";
> +  src = fetchzip {
> +    url = "https://petr.olsak.net/ftp/olsak/grid/grid.tgz";

There's no mention of the version in the url so it is not a stable url and this is subject to break easily. Is there a repository available somewhere that could be used instead ?
