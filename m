From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdecl: 18.5 -> 18.7.2
Date: Sun, 18 Oct 2026 12:50:45 +0000
Message-ID: <575496.rc4307081011@nixpkgs.nixlore.dev>
In-Reply-To: <575496.patch.29c8a95657bf@nixpkgs.nixlore.dev>
References: <575496@nixpkgs.nixlore.dev> <575496.patch.29c8a95657bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575496#discussion_r4307081011
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
> @@ -70,9 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    maintainers = with lib.maintainers; [ sigmanificient ];
> +    maintainers = with lib.maintainers; [
> +      sigmanificient
> +      zirancumin
> +    ];
>      platforms = lib.platforms.unix;
>      mainProgram = "cdecl";
> -    broken = true;

Ugh i'm learning this what marked as broken in https://github.com/NixOS/nixpkgs/commit/815ed5f9a7768cb1f34ab23d8c4b5c18f440b658...
