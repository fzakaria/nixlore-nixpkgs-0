From: "Unradelic" <Unradelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.droidcam-obs: switch to ffmpeg 8
Date: Thu, 18 Dec 2025 00:49:27 +0000
Message-ID: <469141.rc2629110476@nixpkgs.nixlore.dev>
In-Reply-To: <469141.patch.474e091eddd9@nixpkgs.nixlore.dev>
References: <469141@nixpkgs.nixlore.dev> <469141.patch.474e091eddd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469141#discussion_r2629110476
X-GitHub-Login: Unradelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
> @@ -21,6 +22,15 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-hxG/v15Q4D+6LU4BNV6ErSa1WvPk4kMPl07pIqiMcc4=";
>    };
>  
> +  patches = [
> +    # Fix build with ffmpeg 8 / libavcodec 62
> +    # TODO: Drop this once v2.4.3+ is released

Very important TODO
