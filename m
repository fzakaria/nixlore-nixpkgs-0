From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: support building with ffmpeg 8
Date: Sat, 08 Nov 2025 15:22:23 +0000
Message-ID: <456828.rc2506976675@nixpkgs.nixlore.dev>
In-Reply-To: <456828.rc2501735331@nixpkgs.nixlore.dev>
References: <456828@nixpkgs.nixlore.dev> <456828.rc2501735331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456828#discussion_r2506976675
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlt/package.nix b/pkgs/by-name/ml/mlt/package.nix
> @@ -6,7 +6,7 @@
>    cmake,
>    pkg-config,
>    which,
> -  ffmpeg_7,
> +  ffmpeg,

Given this is just a revert from the previous PR, I'd leave this up to the maintainers of this package.
