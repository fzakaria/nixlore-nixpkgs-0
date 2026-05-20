From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assaultcube: add Darwin support
Date: Wed, 20 May 2026 21:02:46 +0000
Message-ID: <522057.rc3277155966@nixpkgs.nixlore.dev>
In-Reply-To: <522057.patch.064c910eefb6@nixpkgs.nixlore.dev>
References: <522057@nixpkgs.nixlore.dev> <522057.patch.064c910eefb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522057#discussion_r3277155966
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assaultcube/package.nix b/pkgs/by-name/as/assaultcube/package.nix
> @@ -80,28 +103,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      makeWrapper $out/bin/ac_client $out/bin/assaultcube \
> -        --chdir "$out/share/games/assaultcube" --add-flags "--home=\$HOME/.assaultcube/v1.2next --init"
> -    fi
> +    makeWrapper $out/bin/ac_client $out/bin/assaultcube \
> +      --chdir "$out/share/games/assaultcube" \
> +      --add-flags "--home=\$HOME/.assaultcube/v1.2next --init"
>  
> -    if (test -e source/src/ac_server) then

Same as `ac_client`, but with `ac_server`.
