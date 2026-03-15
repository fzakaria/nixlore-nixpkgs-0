From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: init at 0.4.1
Date: Sun, 15 Mar 2026 19:44:59 +0000
Message-ID: <500184.rc2937254782@nixpkgs.nixlore.dev>
In-Reply-To: <500184.rc2937245082@nixpkgs.nixlore.dev>
References: <500184@nixpkgs.nixlore.dev> <500184.rc2937245082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500184#discussion_r2937254782
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    description = "Dynamic tiling wayland compositor";
> +    homepage = "https://codeberg.org/river/river";
> +    longDescription = ''
> +      river is a dynamic tiling Wayland compositor with flexible runtime
> +      configuration.
> +    '';
> +    changelog = "https://codeberg.org/river/river/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

Added `mit`.
