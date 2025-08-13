From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] tutanota-desktop: 277.250414.1 -> 299.250725.1
Date: Wed, 13 Aug 2025 20:04:32 +0000
Message-ID: <433103.rc2274507693@nixpkgs.nixlore.dev>
In-Reply-To: <433103.patch.544e965ac81c@nixpkgs.nixlore.dev>
References: <433103@nixpkgs.nixlore.dev> <433103.patch.544e965ac81c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433103#discussion_r2274507693
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
> @@ -38,9 +38,9 @@ appimageTools.wrapType2 rec {
> [...]
>      homepage = "https://tuta.com/";
>      changelog = "https://github.com/tutao/tutanota/releases/tag/tutanota-desktop-release-${version}";
> -    license = licenses.gpl3Only;
> -    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    maintainers = [ ];
> +    license = lib.licenses.gpl3Only;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ ];

A backport should really not be concerned about refactoring like this.
