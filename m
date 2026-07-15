From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslviewer: fix audio device handling
Date: Wed, 15 Jul 2026 14:43:35 +0000
Message-ID: <541951.rc3588236093@nixpkgs.nixlore.dev>
In-Reply-To: <541951.patch.edf645982434@nixpkgs.nixlore.dev>
References: <541951@nixpkgs.nixlore.dev> <541951.patch.edf645982434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541951#discussion_r3588236093
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ffmpeg_7
>      python3
>    ];
> -
> +  patches = [ ./patches/0001-fix-miniaudio-device-id-handling.patch ];

please link to the pr in a comment
