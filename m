From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan: 0.6.3.3 -> 0.7.0.1; add ngi team
Date: Wed, 29 Oct 2025 19:47:46 +0000
Message-ID: <456745.rc2475142122@nixpkgs.nixlore.dev>
In-Reply-To: <456745.patch.69d4092d192d@nixpkgs.nixlore.dev>
References: <456745@nixpkgs.nixlore.dev> <456745.patch.69d4092d192d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456745#discussion_r2475142122
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
> @@ -104,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libxcb
>      libxkbcommon
>      libgbm
> +    luajit

Maybe add that conditionally based on `useBuiltinLua`?
