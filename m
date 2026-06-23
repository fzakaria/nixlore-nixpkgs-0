From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Tue, 23 Jun 2026 19:23:05 +0000
Message-ID: <514056.rc3462355734@nixpkgs.nixlore.dev>
In-Reply-To: <514056.rc3446488579@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.rc3446488579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3462355734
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

I've taken out the gst-rs update commit out of this PR now.
