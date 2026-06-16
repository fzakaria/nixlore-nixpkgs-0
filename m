From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: move some hooks to pkgs/by-name
Date: Tue, 16 Jun 2026 11:16:55 +0000
Message-ID: <532125.rc3420255885@nixpkgs.nixlore.dev>
In-Reply-To: <532125.patch.258f97415d07@nixpkgs.nixlore.dev>
References: <532125@nixpkgs.nixlore.dev> <532125.patch.258f97415d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532125#discussion_r3420255885
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/package.nix b/pkgs/by-name/au/auto-patchelf/package.nix
> @@ -38,6 +38,9 @@ stdenv.mkDerivation {
>      mainProgram = "auto-patchelf";
>      license = lib.licenses.mit;
>      platforms = lib.platforms.unix;
> -    maintainers = with lib.maintainers; [ Scrumplex ];
> +    maintainers = with lib.maintainers; [
> +      Scrumplex
> +      layus
> +    ];

Makes sense here, but do not add maintainers on packages without their approval in general.
