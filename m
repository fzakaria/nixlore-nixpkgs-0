From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Fri, 26 Jun 2026 01:16:00 +0000
Message-ID: <535399.rc3478627642@nixpkgs.nixlore.dev>
In-Reply-To: <535399.rc3478594215@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev> <535399.rc3478594215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#discussion_r3478627642
X-GitHub-Login: tree-sapii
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

Yea, I want to support this package in the future, I depend on it for a lot.
