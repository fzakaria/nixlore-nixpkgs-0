From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: migrate applications/audio to by-name/ part 2
Date: Tue, 21 Oct 2025 13:08:46 +0000
Message-ID: <454032.rc2448190360@nixpkgs.nixlore.dev>
In-Reply-To: <454032.patch.60b91288d914@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev> <454032.patch.60b91288d914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032#discussion_r2448190360
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jack-autoconnect/package.nix b/pkgs/by-name/ja/jack-autoconnect/package.nix
> @@ -1,13 +1,12 @@
> [...]
>    pkg-config,
> -  qmake,
> -  qtbase,
>    libjack2,
> +  libsForQt5,
>  }:
> -mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {

Same here, finalAttrs unused.
