From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Mon, 22 Jun 2026 09:57:06 +0000
Message-ID: <514056.rc3451297950@nixpkgs.nixlore.dev>
In-Reply-To: <514056.rc3446539074@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.rc3446539074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3451297950
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
> @@ -34,6 +34,11 @@ stdenv.mkDerivation {
>      export STRIP_VIRTUAL_CHANNEL_CAMHAL=ON
>    '';
>  
> +  separateDebugInfo = true;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

Thanks, had to move NIX_CFLAGS_COMPILE to env. Fixed locally, will push the fix in a few minutes
