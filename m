From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: 0.13.1 -> 0.14.0
Date: Fri, 10 Oct 2025 16:51:46 +0000
Message-ID: <450677.rc2421227789@nixpkgs.nixlore.dev>
In-Reply-To: <450677.rc2421192365@nixpkgs.nixlore.dev>
References: <450677@nixpkgs.nixlore.dev> <450677.rc2421192365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450677#discussion_r2421227789
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
> @@ -35,14 +41,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    env = {
>      GEN_ARTIFACTS = "artifacts";
>      OPENSSL_NO_VENDOR = true;
> -    # to not have "unknown hash" in help output
>      TYPST_VERSION = finalAttrs.version;

build script read it from Cargo.toml
