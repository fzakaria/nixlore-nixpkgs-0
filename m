From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Mon, 22 Dec 2025 23:57:06 +0000
Message-ID: <472655.rc2641548486@nixpkgs.nixlore.dev>
In-Reply-To: <472655.patch.a200cf1dac3d@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.patch.a200cf1dac3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2641548486
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -308,6 +308,7 @@ stdenv.mkDerivation (
>        '';
>  
>        env = {
> +        inherit qtPluginPrefix qtQmlPrefix;

I'm actually not sure anymore if we still need this (I hope not), but I'm in the middle of another rebuild now so I can't check.
