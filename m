From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: 0.6.3-beta -> 0.6.4-beta
Date: Thu, 21 Aug 2025 10:02:50 +0000
Message-ID: <434719.rc2290552893@nixpkgs.nixlore.dev>
In-Reply-To: <434719.patch.08f4cdc305e4@nixpkgs.nixlore.dev>
References: <434719@nixpkgs.nixlore.dev> <434719.patch.08f4cdc305e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434719#discussion_r2290552893
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/briar-desktop/package.nix b/pkgs/by-name/br/briar-desktop/package.nix
> @@ -58,6 +59,8 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

This needs a custom update script, because `nix-update` can't check the briar page.
