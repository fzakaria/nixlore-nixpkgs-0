From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.imgborders: init at 1.0.1
Date: Thu, 02 Apr 2026 14:52:08 +0000
Message-ID: <506018.rc3028545810@nixpkgs.nixlore.dev>
In-Reply-To: <506018.rc3028427158@nixpkgs.nixlore.dev>
References: <506018@nixpkgs.nixlore.dev> <506018.rc3028427158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506018#discussion_r3028545810
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib
> +    mv imgborders.so $out/lib/libimgborders.so
> +
> +    runHook postInstall
> +  '';

Okay confirmed. When i try [my patch](https://codeberg.org/mrdev023/imgborders/commit/a426a83374fc7edd88c41180f7dc1a6d3a064989) i got libimgborders.so
