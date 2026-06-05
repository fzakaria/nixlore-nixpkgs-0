From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Fri, 05 Jun 2026 10:51:25 +0000
Message-ID: <528074.rc3362143977@nixpkgs.nixlore.dev>
In-Reply-To: <528074.patch.b4e0d9b9dbf5@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev> <528074.patch.b4e0d9b9dbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#discussion_r3362143977
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rustc-chain.nix b/pkgs/development/compilers/rust/make-rustc-chain.nix
> @@ -0,0 +1,166 @@
> [...]
> +#     no rustc-dev); only the final link does the full build.
> +#
> +# `mrustcStage0` must be an attrset `{ rustc; cargo; }` exposing rustc 1.90.0 and
> +# a matching cargo (e.g. `{ rustc = mrustc-bootstrap; cargo = mrustc-bootstrap; }`,
> +# since that derivation provides both `bin/rustc` and `bin/cargo`).
> +#
> +# The whole chain builds on LLVM 21, which matches rustc 1.90–1.96 and is the
> +# Nixpkgs default `llvmPackages`. x86_64-linux only (matches mrustc).

See previous re "default" not being a stable comment.
