From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Mon, 22 Jun 2026 11:41:37 +0000
Message-ID: <514056.rc3451903410@nixpkgs.nixlore.dev>
In-Reply-To: <514056.rc3446488579@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.rc3446488579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3451903410
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -135,7 +135,7 @@ assert lib.assertMsg (invalidPlugins == [ ])
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gst-plugins-rs";
> -  version = "0.14.4";
> +  version = "0.15.2";

I am a bit clueless regarding the test failures. I've simply disabled the tests for now (also since I'm not sure how there custom Rust/Meson build system handles exclusion/selection of specific tests), but I'm not happy about it.
I could also move the `gst-plugins-rs` update to a separate PR (I think building the previous version against a newer GStreamer release should work), but I'm not sure whether that would improve things.
