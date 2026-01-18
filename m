From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plezy: init at 1.14.1
Date: Sun, 18 Jan 2026 10:32:37 +0000
Message-ID: <480884.rc2702293701@nixpkgs.nixlore.dev>
In-Reply-To: <480884.patch.77a1e2962e7c@nixpkgs.nixlore.dev>
References: <480884@nixpkgs.nixlore.dev> <480884.patch.77a1e2962e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480884#discussion_r2702293701
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    install -Dm644 assets/plezy.png $out/share/icons/hicolor/128x128/apps/plezy.png
> +    for size in 16 24 32 48 64 256 512; do
> +      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
> +      convert assets/plezy.png -resize ''${size}x''${size} $out/share/icons/hicolor/''${size}x''${size}/apps/plezy.png
> +    done
> +  '';
> +
> +  passthru.updateScript = writeShellApplication {

Please take a look at other Flutter applications.
