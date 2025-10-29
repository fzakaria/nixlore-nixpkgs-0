From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Wed, 29 Oct 2025 06:51:58 +0000
Message-ID: <456583.rc2471913222@nixpkgs.nixlore.dev>
In-Reply-To: <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2471913222
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    '';
> +
> +  meta = {
> +    description = "Shimeji reimplementation for Wayland in C";
> +    homepage = "https://github.com/CluelessCatBurger/wl_shimeji/";
> +    license = lib.licenses.gpl2;
> +    maintainers = with lib.maintainers; [ readf0x ];
> +  };

must also specify `meta.platforms`, without them Hydra won't build and cache the package (and plain stdenv doesn't have any predefined)
