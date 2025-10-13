From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc963Binary: drop
Date: Mon, 13 Oct 2025 17:02:35 +0000
Message-ID: <444249.rc2426875962@nixpkgs.nixlore.dev>
In-Reply-To: <444249.rc2426626674@nixpkgs.nixlore.dev>
References: <444249@nixpkgs.nixlore.dev> <444249.rc2426626674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249#discussion_r2426875962
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -49,7 +49,7 @@
>  
>  - GHC 8.6, 8.10, 9.0, 9.2, and their package sets have been removed.
>  
> -- Support for bootstrapping native GHC compilers on 32‐bit ARM and little‐endian 64‐bit PowerPC has been dropped.
> +- Support for bootstrapping native GHC compilers on i686, 32‐bit ARM and little‐endian 64‐bit PowerPC has been dropped.
>    The latter was probably broken anyway.
>    If there is interest in restoring support for these architectures, it should be possible to cross‐compile a bootstrap GHC binary.

Dropped the i686-drop commit, so this doesn't apply anymore.
