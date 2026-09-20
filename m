From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tux-manager: init at 1.0.8
Date: Sun, 20 Sep 2026 20:58:35 +0000
Message-ID: <510611.rc4058071919@nixpkgs.nixlore.dev>
In-Reply-To: <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
References: <510611@nixpkgs.nixlore.dev> <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510611#discussion_r4058071919
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tux-manager/package.nix b/pkgs/by-name/tu/tux-manager/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    mkdir -p $out/bin
> +    cp tux-manager $out/bin/tux-manager
> +
> +    mkdir -p $out/share/icons/hicolor/scalable/apps/
> +    cp ${finalAttrs.src}/src/tux_manager_icon.svg $out/share/icons/hicolor/scalable/apps/tux-manager.svg
> +
> +    mkdir -p $out/share/applications
> +    cp ${finalAttrs.src}/packaging/data/io.github.benapetr.TuxManager.desktop $out/share/applications/io.github.benapetr.TuxManager.desktop

The desktop file specifies tux_manager_icon as app icon, not tux-manager.
