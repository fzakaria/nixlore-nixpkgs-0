From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Mon, 22 Jun 2026 05:47:02 +0000
Message-ID: <533880.rc3450039070@nixpkgs.nixlore.dev>
In-Reply-To: <533880.patch.0b63acf0db65@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.patch.0b63acf0db65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3450039070
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  buildInputs = [
> +    qt6.qtsvg
> +  ];
> +  nativeBuildInputs = [
> +    qt6.wrapQtAppsHook
> +    qt6.qtbase
> +    imagemagick
> +    cacert

This one also, `buildPhase` builds fine without it, but `checkPhase` required it, better home for it is `nativeCheckInputs`
