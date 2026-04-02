From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.imgborders: init at 1.0.1
Date: Thu, 02 Apr 2026 14:43:53 +0000
Message-ID: <506018.rc3028498565@nixpkgs.nixlore.dev>
In-Reply-To: <506018.rc3028427158@nixpkgs.nixlore.dev>
References: <506018@nixpkgs.nixlore.dev> <506018.rc3028427158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506018#discussion_r3028498565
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

Maybe https://codeberg.org/zacoons/imgborders/src/commit/63d3508aa3367f82f8ba1c31b562f8964e7b250c/CMakeLists.txt#L22 is source of the missing prefix
