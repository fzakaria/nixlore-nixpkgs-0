From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sweet plasma style theme for kde
Date: Wed, 19 Aug 2026 21:42:46 +0000
Message-ID: <554080.rc3816934883@nixpkgs.nixlore.dev>
In-Reply-To: <554080.patch.7c61a31efb8c@nixpkgs.nixlore.dev>
References: <554080@nixpkgs.nixlore.dev> <554080.patch.7c61a31efb8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554080#discussion_r3816934883
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/sweet-kde/package.nix b/pkgs/by-name/sk/sweet-kde/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook preBuild
> +    mkdir -p plasma/desktoptheme/Sweet
> +    mv dialogs plasma/desktoptheme/Sweet/dialogs
> +    mv icons plasma/desktoptheme/Sweet/icons
> +    mv preview plasma/desktoptheme/Sweet/preview
> +    mv widgets plasma/desktoptheme/Sweet/widgets
> +    mv colors plasma/desktoptheme/Sweet/colors
> +    mv metadata.desktop plasma/desktoptheme/Sweet/metadata.desktop

Cannot this just be inlined into `installPhase` and probably also reduced down to just one `mv` to not have to repeat the destination each time?
