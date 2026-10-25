From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uu-grep: init at 0.2.0
Date: Sun, 25 Oct 2026 09:47:56 +0000
Message-ID: <578261.rc4370386977@nixpkgs.nixlore.dev>
In-Reply-To: <578261.rc4368307560@nixpkgs.nixlore.dev>
References: <578261@nixpkgs.nixlore.dev> <578261.rc4368307560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578261#discussion_r4370386977
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uu-grep/package.nix b/pkgs/by-name/uu/uu-grep/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "uu-grep";

[https://github.com/uutils/util-linux/blob/0cb1f90b9983c504a7f895ba65caa4b0b1f51c20/Cargo.toml#L7](https://github.com/uutils/util-linux/blob/0cb1f90b9983c504a7f895ba65caa4b0b1f51c20/Cargo.toml#L7) Since util-linux cannot be used, using `uutils-util-linux` is reasonable.
Using `uu-grep` implies it is largely consistent with the upstream `uu_grep`.
