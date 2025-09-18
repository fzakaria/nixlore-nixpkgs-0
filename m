From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Thu, 18 Sep 2025 09:53:29 +0000
Message-ID: <443828.rc2358282138@nixpkgs.nixlore.dev>
In-Reply-To: <443828.rc2358069940@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev> <443828.rc2358069940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2358282138
X-GitHub-Login: redianthus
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

I am not sure which directory you are talking about, are you talking about the git *repository*? It actually contains two plugins (mdbook-tabs and mdbook-trunk), which are two distinct crates ([mdbook-tabs](https://crates.io/crates/mdbook-tabs) and [mdbook-trunk](https://crates.io/crates/mdbook-trunk)), but none of them is called `mdbook-plugins`, this is simply the repository name. I did not find a way to only build and install only `mdbookplugins`.

I removed the `cargo-` in the name.
