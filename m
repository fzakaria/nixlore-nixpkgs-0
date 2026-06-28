From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamtype: De-vendor libgit2
Date: Sun, 28 Jun 2026 06:15:20 +0000
Message-ID: <535671.rc3487447523@nixpkgs.nixlore.dev>
In-Reply-To: <535671.patch.509aac82b28f@nixpkgs.nixlore.dev>
References: <535671@nixpkgs.nixlore.dev> <535671.patch.509aac82b28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535671#discussion_r3487447523
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamtype/package.nix b/pkgs/by-name/te/teamtype/package.nix
> @@ -52,6 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        prince213
>        ethancedwards8
> +      alerque

Can you make your maintainer addition a separate commit?

Otherwise LGTM.
