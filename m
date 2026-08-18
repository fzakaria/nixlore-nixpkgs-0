From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Tue, 18 Aug 2026 18:43:47 +0000
Message-ID: <551844.rc3806935098@nixpkgs.nixlore.dev>
In-Reply-To: <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r3806935098
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -304,104 +361,90 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "sbc"
> +    "spandsp"
> +    "dvb"
> +    "fbdev"
> +    "uvcgadget" # requires gudev
> +    "uvch264" # requires gudev
> +    "v4l2codecs" # requires gudev
> +    "ladspa" # requires lrdf

`aja` previously enabled above, please only enable/disable once (i.e., move the darwin condition to aja flag)
