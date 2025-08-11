From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: 1.6.9 -> 1.6.10
Date: Mon, 11 Aug 2025 21:57:38 +0000
Message-ID: <432694.rc2268108654@nixpkgs.nixlore.dev>
In-Reply-To: <432694.patch.9186fc5cb21d@nixpkgs.nixlore.dev>
References: <432694@nixpkgs.nixlore.dev> <432694.patch.9186fc5cb21d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432694#discussion_r2268108654
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
> @@ -31,61 +40,73 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    udev
> +    xorg.libX11
> +    xorg.libXcomposite
> +    xorg.libXdamage
> +    xorg.libXext
> +    xorg.libXfixes
> +    xorg.libXrandr
> +    xorg.libxcb

You can directly import theses without the `xorg.` prefix!
