From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-wayland-hotkeys: init at 1.1.0
Date: Thu, 19 Mar 2026 22:39:18 +0000
Message-ID: <467529.rc2963079493@nixpkgs.nixlore.dev>
In-Reply-To: <467529.patch.d6931c4632f2@nixpkgs.nixlore.dev>
References: <467529@nixpkgs.nixlore.dev> <467529.patch.d6931c4632f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467529#discussion_r2963079493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    obs-studio
> +    qtbase
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  meta = {
> +    description = "An OBS Studio plugin to integrate OBS hotkeys with the wayland global shortcuts portal";

```suggestion
    description = "OBS Studio plugin to integrate OBS hotkeys with the Wayland global shortcuts portal";
```
