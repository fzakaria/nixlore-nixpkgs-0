From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanagawa-gtk-theme: reinit at 0-unstable-2023-07-03
Date: Wed, 30 Sep 2026 16:59:34 +0000
Message-ID: <568459.rc4147174018@nixpkgs.nixlore.dev>
In-Reply-To: <568459.rc4144480832@nixpkgs.nixlore.dev>
References: <568459@nixpkgs.nixlore.dev> <568459.rc4144480832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568459#discussion_r4147174018
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix b/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/themes
> +    cp -a themes/* $out/share/themes
> +
> +    # The GTK2 themes need gtk-engine-murrine, which is no longer packaged.
> +    rm -r $out/share/themes/*/gtk-2.0

Nothing is built here and no installer is provided, so there is nothing to upstream.
