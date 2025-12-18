From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.5 -> 0.2.11
Date: Thu, 18 Dec 2025 06:23:42 +0000
Message-ID: <471733.rc2629737597@nixpkgs.nixlore.dev>
In-Reply-To: <471733.rc2629035283@nixpkgs.nixlore.dev>
References: <471733@nixpkgs.nixlore.dev> <471733.rc2629035283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471733#discussion_r2629737597
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -68,6 +69,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      tauriBuildFlags+=(
>        "--config"
>        "$tauriConfPath"
> +      # Skips the version mismatch check (and accepts the consequences)
> +      # ref: https://github.com/atuinsh/desktop/issues/313
> +      "--ignore-version-mismatches"

Yeah. Sadly, Atuin-desktop does not have any CLI as of now. A CLI runner is in development, but it will only be available in the future updates.
