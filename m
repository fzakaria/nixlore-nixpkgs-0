From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Mon, 22 Jun 2026 08:11:53 +0000
Message-ID: <533880.rc3450690657@nixpkgs.nixlore.dev>
In-Reply-To: <533880.rc3450024055@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.rc3450024055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3450690657
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    qt6.qtsvg
> +  ];
> +  nativeBuildInputs = [
> +    qt6.wrapQtAppsHook
> +    qt6.qtbase
> +    imagemagick
> +    cacert
> +    gitMinimal

It is not an library, and we already wrap the build product with `gitMinimal` so, it is not needed here and the only place left where it is needed is `checkPhase` :)
