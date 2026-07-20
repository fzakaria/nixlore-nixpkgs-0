From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] extera-next: init at unstable-2026-07-17
Date: Mon, 20 Jul 2026 08:03:38 +0000
Message-ID: <543540.rc3612787111@nixpkgs.nixlore.dev>
In-Reply-To: <543540.patch.8b75215ec9c3@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev> <543540.patch.8b75215ec9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540#discussion_r3612787111
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extera-next/package.nix b/pkgs/by-name/ex/extera-next/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    };
> +
> +    postInstall = ''
> +      FAV=$out/app/extera-next/data/flutter_assets/assets/favicon.png
> +      ICO=$out/share/icons
> +
> +      for size in 24 32 42 64 128 256 512; do
> +        D=$ICO/hicolor/''${size}x''${size}/apps

$ICO is only used once, so just put $out/share/icons in directly
