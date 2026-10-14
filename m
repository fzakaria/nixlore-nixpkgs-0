From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Wed, 14 Oct 2026 21:06:28 +0000
Message-ID: <551844.rc4276265521@nixpkgs.nixlore.dev>
In-Reply-To: <551844.rc4017432664@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.rc4017432664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r4276265521
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -151,6 +173,10 @@ stdenv.mkDerivation (finalAttrs: {
>      gstreamer # for gst-tester-1.0
>      gobject-introspection
>    ]
> +  ++ lib.optionals vulkanSupport [
> +    # alternative: glslang
> +    shaderc

right, sounds reasonable, switched to glslang
