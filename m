From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celler: init at 0-unstable-2026-11-09
Date: Wed, 25 Nov 2026 11:47:51 +0000
Message-ID: <563840.rc4694416176@nixpkgs.nixlore.dev>
In-Reply-To: <563840.patch.da8bab65815b@nixpkgs.nixlore.dev>
References: <563840@nixpkgs.nixlore.dev> <563840.patch.da8bab65815b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563840#discussion_r4694416176
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celler/package.nix b/pkgs/by-name/ce/celler/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  xz,
> +  zstd,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "celler";
> +  version = "0-unstable-2026-11-09";

Can you can package 1.0.0-rc.1 instead?
