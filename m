From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sat, 18 Jul 2026 19:59:57 +0000
Message-ID: <543239.rc3609093841@nixpkgs.nixlore.dev>
In-Reply-To: <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609093841
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pkg-config,
> +  rustPlatform,
> +  texliveBasic,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +  strictDeps = true;

This is already enabled by `buildRustPackage` ([source](https://github.com/NixOS/nixpkgs/blob/354fc632bad603d5f41fe0bf51d8f5c28f386ea7/pkgs/build-support/rust/build-rust-package/default.nix#L176)).
