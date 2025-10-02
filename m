From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: switch to fetchpatch
Date: Thu, 02 Oct 2025 20:10:11 +0000
Message-ID: <448052.rc2399945850@nixpkgs.nixlore.dev>
In-Reply-To: <448052.patch.89a4017b0b90@nixpkgs.nixlore.dev>
References: <448052@nixpkgs.nixlore.dev> <448052.patch.89a4017b0b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448052#discussion_r2399945850
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -55,15 +55,16 @@ buildPythonPackage rec {
> [...]
>        # https://github.com/imageio/imageio/pull/1144
>        name = "fix-pyav-13-1-compat";
>        url = "https://github.com/imageio/imageio/commit/eadfc5906f5c2c3731f56a582536dbc763c3a7a9.patch";
>        excludes = [
>          "setup.py"
>        ];
> -      hash = "sha256-xBYdhK6XmJJuChqXOIdRVf8X6/GpWLG+21+cPVZ4bVg=";
> +      # hash = "sha256-xBYdhK6XmJJuChqXOIdRVf8X6/GpWLG+21+cPVZ4bVg=";

Should we remove the commented out line?
