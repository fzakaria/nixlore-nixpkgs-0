From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt: 3.1.15 -> 3.1.16, add update script
Date: Tue, 31 Mar 2026 11:29:41 +0000
Message-ID: <503212.rc3015278459@nixpkgs.nixlore.dev>
In-Reply-To: <503212.rc3014976785@nixpkgs.nixlore.dev>
References: <503212@nixpkgs.nixlore.dev> <503212.rc3014976785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503212#discussion_r3015278459
X-GitHub-Login: VZstless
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

atlarator IS VZstless.
https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L28816C1-L28821C5
