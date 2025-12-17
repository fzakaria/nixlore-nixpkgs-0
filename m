From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: rename to jellyfin-desktop
Date: Wed, 17 Dec 2025 14:17:06 +0000
Message-ID: <470833.rc2627248144@nixpkgs.nixlore.dev>
In-Reply-To: <470833.rc2619339916@nixpkgs.nixlore.dev>
References: <470833@nixpkgs.nixlore.dev> <470833.rc2619339916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470833#discussion_r2627248144
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-desktop/default.nix b/pkgs/applications/video/jellyfin-desktop/default.nix
> @@ -78,6 +83,6 @@ stdenv.mkDerivation rec {
>        kranzes
>        paumr
>      ];
> -    mainProgram = "jellyfinmediaplayer";
> +    mainProgram = "jellyfindesktop";

Apparently the `jellyfin-media-player` package does not run using `jellyfinmediaplayer`, it runs using `jellyfin-desktop` somehow, must be set upstream I guess.
