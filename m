From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 12 Jan 2026 20:40:52 +0000
Message-ID: <479368.rc2683842242@nixpkgs.nixlore.dev>
In-Reply-To: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2683842242
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    cat > "$out/share/applications/com.hypixel.HytaleLauncher.desktop" <<'desktop'
> +    [Desktop Entry]
> +    Type=Application
> +    Name=Hytale Launcher
> +    Exec=hytale-launcher
> +    Terminal=false
> +    Categories=Game;
> +    desktop

Can you use [makeDesktopItem](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/trivial-build-helpers.chapter.md#makedesktopitem-trivial-builder-makedesktopitem) instead?
