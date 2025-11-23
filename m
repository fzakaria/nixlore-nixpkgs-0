From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: move to pkgs/by-name
Date: Sun, 23 Nov 2025 18:06:35 +0000
Message-ID: <464307.rc2554236532@nixpkgs.nixlore.dev>
In-Reply-To: <464307.rc2554205129@nixpkgs.nixlore.dev>
References: <464307@nixpkgs.nixlore.dev> <464307.rc2554205129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464307#discussion_r2554236532
X-GitHub-Login: quantenzitrone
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

for libjack2 yes, but i would like to keep the ffmpeg override so we can remove it easily on the next cmus update
