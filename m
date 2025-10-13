From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 12:52:57 +0000
Message-ID: <445672.rc2426265663@nixpkgs.nixlore.dev>
In-Reply-To: <445672.r3331480996@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.r3331480996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2426265663
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/iserv-proxy/default.nix b/pkgs/development/tools/haskell/iserv-proxy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ghci,
> +  lib,
> +  libiserv,
> +  network,
> +}:
> +mkDerivation {
> +  pname = "iserv-proxy";
> +  version = "9.3";

This needs to be `9.3.-unstable-2025-06-21` right now (but would need to adjusted when updating the commit as well)
