From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charon: init at 2026.08.15
Date: Sat, 05 Dec 2026 18:25:22 +0000
Message-ID: <598053.rc4812642664@nixpkgs.nixlore.dev>
In-Reply-To: <598053.patch.63bb766bbcd9@nixpkgs.nixlore.dev>
References: <598053@nixpkgs.nixlore.dev> <598053.patch.63bb766bbcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598053#discussion_r4812642664
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/charon/package.nix b/pkgs/by-name/ch/charon/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    bintools
> +  ];
> +
> +  doCheck = false;
> +
> +  # Charon requires the rust toolchain at runtime for the semantic parsing stuff
> +  postFixup = ''

Copied from https://github.com/AeneasVerif/charon/blob/faeac32fe9c78aaf859080b44f2d8c8f6f13dd41/flake.nix#L62-L75
