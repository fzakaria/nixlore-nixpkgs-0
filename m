From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: disable optional features per default as they are experimental
Date: Tue, 27 Jan 2026 16:18:13 +0000
Message-ID: <470490.rc2732803978@nixpkgs.nixlore.dev>
In-Reply-To: <470490.patch.ccc6c1ca888c@nixpkgs.nixlore.dev>
References: <470490@nixpkgs.nixlore.dev> <470490.patch.ccc6c1ca888c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470490#discussion_r2732803978
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -27,14 +27,13 @@
> [...]
> -  gst-plugins-bad,
> -  gst-vaapi,
> +  gst_all_1,
>    webrtc-audio-processing,
>  }:
>  
> +# Upstream is very deliberate about which features are enabled per default or are automatically enabled.
> +# Everything that is disabled per default has to been seen experimental and should not be enabled without strong reasoning.

Perhaps even a link to https://github.com/NixOS/nixpkgs/issues/469614#issuecomment-3649662176?
