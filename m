From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-ndi: remove, renamed to DistroAV
Date: Sat, 13 Sep 2025 09:16:04 +0000
Message-ID: <438431.rc2346187811@nixpkgs.nixlore.dev>
In-Reply-To: <438431.rc2311685412@nixpkgs.nixlore.dev>
References: <438431@nixpkgs.nixlore.dev> <438431.rc2311685412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438431#discussion_r2346187811
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
> @@ -60,8 +60,6 @@
>  
>    obs-mute-filter = callPackage ./obs-mute-filter.nix { };
>  
> -  obs-ndi = qt6Packages.callPackage ./obs-ndi { };

`obs-ndi = lib.warnOnInstantiate "obsPlugins.obs-ndi has been renamed to obsPlugins.distroav" distroav` note you will need to introduce a rec at the top of the file.
