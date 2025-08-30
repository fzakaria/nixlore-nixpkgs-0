From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-ndi: remove, renamed to DistroAV
Date: Sat, 30 Aug 2025 00:04:09 +0000
Message-ID: <438431.rc2311685412@nixpkgs.nixlore.dev>
In-Reply-To: <438431.patch.efc9a52b489b@nixpkgs.nixlore.dev>
References: <438431@nixpkgs.nixlore.dev> <438431.patch.efc9a52b489b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438431#discussion_r2311685412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
> @@ -60,8 +60,6 @@
>  
>    obs-mute-filter = callPackage ./obs-mute-filter.nix { };
>  
> -  obs-ndi = qt6Packages.callPackage ./obs-ndi { };

Can we add an alias section to this package set to let users better know that the plugin renamed?
