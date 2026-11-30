From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] COSMIC 1.12.0
Date: Mon, 30 Nov 2026 14:14:32 +0000
Message-ID: <594799.rc4740369556@nixpkgs.nixlore.dev>
In-Reply-To: <594799.patch.7f0a04b38397@nixpkgs.nixlore.dev>
References: <594799@nixpkgs.nixlore.dev> <594799.patch.7f0a04b38397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594799#discussion_r4740369556
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
> @@ -30,33 +30,28 @@ let
> [...]
> -    rustPlatform.bindgenHook
>    ];
>  
>    buildInputs = [
> -    expat
> -    fontconfig
> -    freetype
>      libinput

Also depends on `zstd` now.
