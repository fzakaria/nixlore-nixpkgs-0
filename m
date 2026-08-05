From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annot: init at 0.19.0
Date: Wed, 05 Aug 2026 11:48:08 +0000
Message-ID: <520338.rc3720277601@nixpkgs.nixlore.dev>
In-Reply-To: <520338.patch.1a91a7b5ec60@nixpkgs.nixlore.dev>
References: <520338@nixpkgs.nixlore.dev> <520338.patch.1a91a7b5ec60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520338#discussion_r3720277601
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/annot/package.nix b/pkgs/by-name/an/annot/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "annot";
> +  version = "0.9.1";
> +
> +  __structuredAttrs = true;

I think you need to add `strictDeps = true;` for new packages nowadays.
