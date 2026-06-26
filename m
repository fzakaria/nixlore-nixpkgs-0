From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Fri, 26 Jun 2026 01:05:48 +0000
Message-ID: <535399.rc3478594215@nixpkgs.nixlore.dev>
In-Reply-To: <535399.patch.63ba3230afaf@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev> <535399.patch.63ba3230afaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#discussion_r3478594215
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -240,11 +234,14 @@ buildNpmPackage rec {
> [...]
> +    changelog = "https://github.com/bitwarden/clients/releases/tag/${finalAttrs.src.rev}";
> +    description = "Secure and free password manager for all of your devices";
>      homepage = "https://bitwarden.com";
>      license = lib.licenses.gpl3;
> -    maintainers = with lib.maintainers; [ amarshall ];
> +    maintainers = with lib.maintainers; [
> +      amarshall
> +      tree-sapii

FYI it is not necessary to add yourself unless you’re wanting to commit a bit to maintaining.
