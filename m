From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 09:43:43 +0000
Message-ID: <440273.rc2326717800@nixpkgs.nixlore.dev>
In-Reply-To: <440273.patch.b3aa91b9d9df@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.patch.b3aa91b9d9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2326717800
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -153,5 +153,24 @@ stdenv.mkDerivation rec {
> [...]
> +    #
> +    # (Note that you still have to “draw the rest of the owl” to
> +    # bootstrap the chain of rustc versions between this bootstrap
> +    # and the version currently used in Nixpkgs, anyway, so this was
> +    # already not useful for bootstrapping a Rust compiler for use with
> +    # Nixpkgs without a lot of additional work. See Guix’s Rust
> +    # bootstrap chain, or the non‐Rust minimal bootstrap in Guix and
> +    # Nixpkgs, for inspiration.)

Thanks for this helpful write-up. :)
