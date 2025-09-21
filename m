From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Sun, 21 Sep 2025 22:35:22 +0000
Message-ID: <445085.rc2366422799@nixpkgs.nixlore.dev>
In-Reply-To: <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev> <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#discussion_r2366422799
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/java $out/share/icons
> +
> +    cp -r ${desktopItem}/share/applications $out/share/
> +
> +    jar xf $src jet.png
> +    cp jet.png $out/share/icons/jet.png

use $out/share/icons/hicolor/<scale>/apps
