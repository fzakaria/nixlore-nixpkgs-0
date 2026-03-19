From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-wayland-hotkeys: init at 1.1.0
Date: Thu, 19 Mar 2026 22:39:02 +0000
Message-ID: <467529.rc2963078478@nixpkgs.nixlore.dev>
In-Reply-To: <467529.patch.d6931c4632f2@nixpkgs.nixlore.dev>
References: <467529@nixpkgs.nixlore.dev> <467529.patch.d6931c4632f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467529#discussion_r2963078478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
> @@ -106,6 +106,8 @@
>  
>    obs-vnc = callPackage ./obs-vnc.nix { };
>  
> +  obs-wayland-hotkeys = qt6Packages.callPackage ./obs-wayland-hotkeys/default.nix { };

```suggestion
  obs-wayland-hotkeys = qt6Packages.callPackage ./obs-wayland-hotkeys { };
```
