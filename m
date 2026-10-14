From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidcraft: init at 0.51.2
Date: Wed, 14 Oct 2026 14:43:10 +0000
Message-ID: <573809.rc4272278243@nixpkgs.nixlore.dev>
In-Reply-To: <573809.rc4272047905@nixpkgs.nixlore.dev>
References: <573809@nixpkgs.nixlore.dev> <573809.rc4272047905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573809#discussion_r4272278243
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  #   wrapProgram $out/bin/solidcraft \
> +  #     --prefix LD_LIBRARY_PATH : "${libraryPath pkgs}" \
> +  #     --set-default XDG_DATA_DIRS /usr/local/share:/usr/share \
> +  #     --prefix XDG_DATA_DIRS : "$out/share:${driverShareDir pkgs}"
> +  # '';
> +
> +  meta = {
> +    description = "Rust-native parametric 3D CAD app";

This is adapted from the project's own flake, I leaving it to the original author is best.
