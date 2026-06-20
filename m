From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Sat, 20 Jun 2026 13:56:44 +0000
Message-ID: <514056.rc3446539074@nixpkgs.nixlore.dev>
In-Reply-To: <514056.patch.59c13e1be6d4@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.patch.59c13e1be6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3446539074
X-GitHub-Login: GrimmTheShrimp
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

this one fails to find headers, for some reason
