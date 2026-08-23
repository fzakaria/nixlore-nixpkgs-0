From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.icamerasrc-ipu6: fix version, use finalAttrs
Date: Sun, 23 Aug 2026 03:34:21 +0000
Message-ID: <555584.rc3837623693@nixpkgs.nixlore.dev>
In-Reply-To: <555584.patch.064d839c4df9@nixpkgs.nixlore.dev>
References: <555584@nixpkgs.nixlore.dev> <555584.patch.064d839c4df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555584#discussion_r3837623693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
> @@ -11,14 +11,14 @@
>    apple-sdk_gstreamer,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "icamerasrc-${ipu6-camera-hal.ipuVersion}";
> -  version = "unstable-2025-12-26";
> +  version = "20251226_1140_191_PTL_PV_IoT";

LOL
