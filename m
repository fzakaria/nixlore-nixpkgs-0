From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: move some hooks to pkgs/by-name
Date: Tue, 16 Jun 2026 21:07:36 +0000
Message-ID: <532125.rc3424040541@nixpkgs.nixlore.dev>
In-Reply-To: <532125.rc3420255885@nixpkgs.nixlore.dev>
References: <532125@nixpkgs.nixlore.dev> <532125.rc3420255885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532125#discussion_r3424040541
X-GitHub-Login: mdaniels5757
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

Of course.
