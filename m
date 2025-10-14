From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-toolchain-embedded-bin: init at 21.1.0
Date: Tue, 14 Oct 2025 13:35:49 +0000
Message-ID: <442850.rc2429224473@nixpkgs.nixlore.dev>
In-Reply-To: <442850.patch.36628b5b7320@nixpkgs.nixlore.dev>
References: <442850@nixpkgs.nixlore.dev> <442850.patch.36628b5b7320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442850#discussion_r2429224473
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arm-toolchain-embedded-bin/package.nix b/pkgs/by-name/ar/arm-toolchain-embedded-bin/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +          url = "https://github.com/arm/arm-toolchain/releases/download/release-${version}-ATfE/ATfE-newlib-nano-overlay-${version}.tar.xz";
> +          sha256 = "10r659809gcmpy7h73a5lx5mzziq2cppvq7nhywa44m58yhzlywq";
> +        };
> +      }
> +      .${useOverlay};
> +in
> +
> +stdenv.mkDerivation rec {

Use finalAttrs.
