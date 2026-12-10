From: "Efon845939" <Efon845939@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-island-of-linux: init at 1.1.3
Date: Thu, 10 Dec 2026 09:47:57 +0000
Message-ID: <600246.rc4870356851@nixpkgs.nixlore.dev>
In-Reply-To: <600246.rc4870109681@nixpkgs.nixlore.dev>
References: <600246@nixpkgs.nixlore.dev> <600246.rc4870109681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600246#discussion_r4870356851
X-GitHub-Login: Efon845939
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-island-of-linux/package.nix b/pkgs/by-name/th/the-island-of-linux/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeWrapper
> +    qt6.qtbase
> +  ];

Updated in `v1.1.3`: removed `dontWrapQtApps = true;` and `makeWrapper`, and switched directly to `qt6.wrapQtAppsHook` in `nativeBuildInputs` so installed executables are wrapped following `qt.section.md`.
