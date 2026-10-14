From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidcraft: init at 0.51.2
Date: Wed, 14 Oct 2026 14:24:09 +0000
Message-ID: <573809.rc4272047905@nixpkgs.nixlore.dev>
In-Reply-To: <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
References: <573809@nixpkgs.nixlore.dev> <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573809#discussion_r4272047905
X-GitHub-Login: evanwporter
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

I don’t think the rust native part is necessary
