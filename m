From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: simplified wrapping
Date: Mon, 18 May 2026 22:52:46 +0000
Message-ID: <521733.rc3262652750@nixpkgs.nixlore.dev>
In-Reply-To: <521733.rc3262566473@nixpkgs.nixlore.dev>
References: <521733@nixpkgs.nixlore.dev> <521733.rc3262566473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521733#discussion_r3262652750
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> +    (lib.optional stdenv.hostPlatform.isDarwin makeBinaryWrapper)
>    ];

Thanks! I keep imagining some version of this exists...
