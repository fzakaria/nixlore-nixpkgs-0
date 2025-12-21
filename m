From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: 1.12.6 -> 1.12.7
Date: Sun, 21 Dec 2025 15:30:40 +0000
Message-ID: <472977.rc2637898127@nixpkgs.nixlore.dev>
In-Reply-To: <472977.rc2637897425@nixpkgs.nixlore.dev>
References: <472977@nixpkgs.nixlore.dev> <472977.rc2637897425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472977#discussion_r2637898127
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -23,9 +22,6 @@ let
>    inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
>    executableName = "element-desktop";
>    electron = electron_38;
> -  keytar = callPackage ./keytar {
> -    inherit electron;
> -  };

> This release removes the deprecated keytar dependency.

https://github.com/element-hq/element-desktop/commit/c827e806ea0281ec8a22e38e6cf323f43cb4eb3e
