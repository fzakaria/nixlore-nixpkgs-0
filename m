From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: move to pkgs/by-name
Date: Mon, 24 Nov 2025 02:27:31 +0000
Message-ID: <464307.rc2554515390@nixpkgs.nixlore.dev>
In-Reply-To: <464307.rc2554205129@nixpkgs.nixlore.dev>
References: <464307@nixpkgs.nixlore.dev> <464307.rc2554205129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464307#discussion_r2554515390
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10722,7 +10723,7 @@ with pkgs;
>  
>    clipgrab = libsForQt5.callPackage ../applications/video/clipgrab { };
>  
> -  cmus = callPackage ../applications/audio/cmus {
> +  cmus = callPackage ../by-name/cm/cmus/package.nix {

> i would like to keep the ffmpeg override so we can remove it easily on the next cmus update

You can use `let ffmpeg = ffmpeg_7; in`.
