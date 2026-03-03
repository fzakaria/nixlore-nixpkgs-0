From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Tue, 03 Mar 2026 10:53:13 +0000
Message-ID: <472655.rc2877563335@nixpkgs.nixlore.dev>
In-Reply-To: <472655.rc2874787144@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.rc2874787144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2877563335
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -380,10 +416,14 @@ stdenv.mkDerivation (
>          "-pch"
>        ]
>        ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> -        "-device ${qtPlatformCross stdenv.hostPlatform}"
> -        "-device-option CROSS_COMPILE=${stdenv.cc.targetPrefix}"
> +        "-device"
> +        "${qtPlatformCross stdenv.hostPlatform}"

Done.
