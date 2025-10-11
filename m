From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sdrangel: fix build
Date: Sat, 11 Oct 2025 15:39:29 +0000
Message-ID: <449871.rc2422966907@nixpkgs.nixlore.dev>
In-Reply-To: <449871.rc2422929114@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev> <449871.rc2422929114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871#discussion_r2422966907
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dab_lib/package.nix b/pkgs/by-name/da/dab_lib/package.nix
> @@ -16,12 +16,14 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "JvanKatwijk";
>      repo = "dab-cmdline";
> -    rev = "d615e2ba085f91dc7764cc28dfc4c9df49ee1a93";
> +    rev = "ca810ec564174cc9bdf5e108b42ba858665fa758";

Also forgot to update the hash 😶‍🌫️
