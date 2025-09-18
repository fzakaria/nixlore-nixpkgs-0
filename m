From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Thu, 18 Sep 2025 08:37:26 +0000
Message-ID: <443828.rc2358069940@nixpkgs.nixlore.dev>
In-Reply-To: <443828.r3238154342@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev> <443828.r3238154342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2358069940
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-mdbook-tabs/package.nix b/pkgs/by-name/ca/cargo-mdbook-tabs/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  perl,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-mdbook-tab";

The name here is different from the directory name.
Also, why include cargo in the name? It doesn't seem like upstream is referring to cargo as part of the package name.
