From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sat, 25 Oct 2025 08:58:20 +0000
Message-ID: <445672.rc2462676562@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2462013291@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2462013291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2462676562
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/iserv-proxy/default.nix b/pkgs/development/tools/haskell/iserv-proxy/default.nix
> @@ -0,0 +1,53 @@
> +{

Do we want to be able to recreate this file from cabal2nix in the future? If not, then maybe we can even define the list of non-core dependencies here, provide them as passthru and consume them in configuration-nix for an automatic overlay?

(entirely optional, ofc)
