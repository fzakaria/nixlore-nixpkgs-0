From: "TERRORW0LF" <TERRORW0LF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-wayland-hotkeys: init at 1.1.0
Date: Tue, 14 Apr 2026 17:59:41 +0000
Message-ID: <467529.rc3081439119@nixpkgs.nixlore.dev>
In-Reply-To: <467529.rc3072630679@nixpkgs.nixlore.dev>
References: <467529@nixpkgs.nixlore.dev> <467529.rc3072630679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467529#discussion_r3081439119
X-GitHub-Login: TERRORW0LF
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

Good catch. I somehow forgot that that's a thing.
