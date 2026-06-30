From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Tue, 30 Jun 2026 00:07:43 +0000
Message-ID: <536419.rc3495389768@nixpkgs.nixlore.dev>
In-Reply-To: <536419.rc3488738829@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.rc3488738829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3495389768
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -53,57 +87,104 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optional (withNetRocks && !stdenv.hostPlatform.isDarwin) samba
> +    # ImageViewer plugin
> +    ++ lib.optionals withImageViewer [
> +      imagemagick
> +      ffmpeg
> +    ]
> +    # ADB plugin
> +    ++ lib.optional withADB android-tools

Added
