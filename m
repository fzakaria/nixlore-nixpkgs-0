From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: rename to jellyfin-desktop
Date: Mon, 15 Dec 2025 13:02:28 +0000
Message-ID: <470833.rc2619339916@nixpkgs.nixlore.dev>
In-Reply-To: <470833.patch.108c36953a75@nixpkgs.nixlore.dev>
References: <470833@nixpkgs.nixlore.dev> <470833.patch.108c36953a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470833#discussion_r2619339916
X-GitHub-Login: flandweber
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

```suggestion
    mainProgram = "jellyfin-desktop";
```
maybe I'm missing something, but on linux the current master branch seems to build a binary named 'jellyfin-desktop'
