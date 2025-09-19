From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: replace `util-linux` with `util-linuxMinimal`
Date: Fri, 19 Sep 2025 18:16:47 +0000
Message-ID: <443251.rc2364006357@nixpkgs.nixlore.dev>
In-Reply-To: <443251.patch.c25cd2e5eeda@nixpkgs.nixlore.dev>
References: <443251@nixpkgs.nixlore.dev> <443251.patch.c25cd2e5eeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443251#discussion_r2364006357
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
> @@ -31,8 +28,8 @@ stdenv.mkDerivation {
>    ];
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/zsh/zsh-${version}.tar.xz";
> -    sha256 = "sha256-m40ezt1bXoH78ZGOh2dSp92UjgXBoNuhCrhjhC1FrNU=";
> +    url = "mirror://sourceforge/zsh/zsh-${finalAttrs.version}.tar.xz";

This is wrong https://github.com/NixOS/nixpkgs/issues/310373
