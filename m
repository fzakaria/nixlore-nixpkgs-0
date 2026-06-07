From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper-engine: init at 3.0.0
Date: Sun, 07 Jun 2026 05:35:18 +0000
Message-ID: <527401.rc3368811577@nixpkgs.nixlore.dev>
In-Reply-To: <527401.patch.98ada3a54202@nixpkgs.nixlore.dev>
References: <527401@nixpkgs.nixlore.dev> <527401.patch.98ada3a54202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527401#discussion_r3368811577
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +    mkdir -p $out/share/icons/hicolor/{16x16,32x32,64x64,128x128,256x256,512x512}/apps
> +    cp build/icons/16x16.png $out/share/icons/hicolor/16x16/apps/waypaper-engine.png
> +    cp build/icons/32x32.png $out/share/icons/hicolor/32x32/apps/waypaper-engine.png
> +    cp build/icons/64x64.png $out/share/icons/hicolor/64x64/apps/waypaper-engine.png
> +    cp build/icons/128x128.png $out/share/icons/hicolor/128x128/apps/waypaper-engine.png
> +    cp build/icons/256x256.png $out/share/icons/hicolor/256x256/apps/waypaper-engine.png
> +    cp build/icons/512x512.png $out/share/icons/hicolor/512x512/apps/waypaper-engine.png

Use a loop for all these
