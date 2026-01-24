From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: init at 1.0.23
Date: Sat, 24 Jan 2026 07:30:21 +0000
Message-ID: <483252.rc2723838530@nixpkgs.nixlore.dev>
In-Reply-To: <483252.patch.358f36a564f5@nixpkgs.nixlore.dev>
References: <483252@nixpkgs.nixlore.dev> <483252.patch.358f36a564f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483252#discussion_r2723838530
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/downkyicore/package.nix b/pkgs/by-name/do/downkyicore/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +    printf 'See https://github.com/aria2/aria2/blob/master/COPYING for aria2 licensing information.\n' > $out/lib/downkyicore/aria2_COPYING.txt
> +    printf 'See https://ffmpeg.org/legal.html for FFmpeg licensing information.\n' > $out/lib/downkyicore/FFmpeg_LICENSE.txt
> +
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    cp DownKyi/Resources/favicon.ico downkyicore.ico
> +    icotool -x downkyicore.ico

imagemagick can extract only one.
