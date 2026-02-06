From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpkedit: 4.4.2 -> 5.0.0-beta.1
Date: Fri, 06 Feb 2026 23:23:34 +0000
Message-ID: <445121.rc2776417279@nixpkgs.nixlore.dev>
In-Reply-To: <445121.patch.db4127b086d3@nixpkgs.nixlore.dev>
References: <445121@nixpkgs.nixlore.dev> <445121.patch.db4127b086d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445121#discussion_r2776417279
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -99,29 +100,27 @@ stdenv.mkDerivation (finalAttrs: {
>      xz
>      zlib-ng
>      zstd
> +    mesa

`mesa` should never be in `buildInputs`, see https://github.com/NixOS/nixpkgs/pull/485650
