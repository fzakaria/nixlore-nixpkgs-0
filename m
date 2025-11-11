From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: replace `util-linux` with `util-linuxMinimal`
Date: Tue, 11 Nov 2025 13:03:36 +0000
Message-ID: <443251.rc2514165599@nixpkgs.nixlore.dev>
In-Reply-To: <443251.rc2364006357@nixpkgs.nixlore.dev>
References: <443251@nixpkgs.nixlore.dev> <443251.rc2364006357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443251#discussion_r2514165599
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

> What do you suggest, I saw this pattern in many places in `nixpkgs`. (That doesn't mean it's right, but I'm curious to know what is the correct approach)

A let or rec
