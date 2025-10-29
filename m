From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Wed, 29 Oct 2025 06:51:28 +0000
Message-ID: <456583.rc2471912363@nixpkgs.nixlore.dev>
In-Reply-To: <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2471912363
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +        --set PYTHONPATH "${python}/lib/python3.11/site-packages" \
> +        --prefix PATH : ${lib.makeBinPath [ python ]}
> +    '';
> +
> +  meta = {
> +    description = "Shimeji reimplementation for Wayland in C";
> +    homepage = "https://github.com/CluelessCatBurger/wl_shimeji/";
> +    license = lib.licenses.gpl2;

`lib.licenses.gpl*` with no suffix (Nix variables, not the licenses themselves) are deprecated, choose between `gpl*Only` and `gpl*Plus`. Same applies to AGPL and LGPL
