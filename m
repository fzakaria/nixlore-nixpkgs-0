From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt: 3.1.15 -> 3.1.16, add update script
Date: Tue, 31 Mar 2026 10:27:35 +0000
Message-ID: <503212.rc3014976785@nixpkgs.nixlore.dev>
In-Reply-To: <503212.patch.6eeabf92d69d@nixpkgs.nixlore.dev>
References: <503212@nixpkgs.nixlore.dev> <503212.patch.6eeabf92d69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503212#discussion_r3014976785
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
> @@ -101,13 +102,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    meta = {
>      homepage = "https://salsa.debian.org/apt-team/apt";
>      description = "Command-line package management tools used on Debian-based systems";
>      changelog = "https://salsa.debian.org/apt-team/apt/-/raw/${finalAttrs.version}/debian/changelog";
>      license = with lib.licenses; [ gpl2Plus ];
>      mainProgram = "apt";
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ VZstless ];

This username doesn't match the one you're posting with?
