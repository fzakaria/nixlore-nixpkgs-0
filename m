From: "Kladki" <Kladki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-wayland-hotkeys: init at 1.1.0
Date: Mon, 13 Apr 2026 11:20:54 +0000
Message-ID: <467529.rc3072630679@nixpkgs.nixlore.dev>
In-Reply-To: <467529.patch.d6931c4632f2@nixpkgs.nixlore.dev>
References: <467529@nixpkgs.nixlore.dev> <467529.patch.d6931c4632f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467529#discussion_r3072630679
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "OBS Studio plugin to integrate OBS hotkeys with the Wayland global shortcuts portal";
> +    homepage = "https://github.com/leia-uwu/obs-wayland-hotkeys";
> +    maintainers = with lib.maintainers; [ terrorw0lf ];
> +    license = lib.licenses.gpl2;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

I might be wrong here, but this makes some sense to me.
```suggestion
    platforms = lib.platforms.linux;
```
