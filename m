From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qhs: fix dependency bounds and tests
Date: Fri, 08 May 2026 08:17:02 +0000
Message-ID: <517630.rc3207349080@nixpkgs.nixlore.dev>
In-Reply-To: <517630@nixpkgs.nixlore.dev>
References: <517630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517630#discussion_r3207349080
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix

These changes should be in `configuration-common.nix` - they relate to, at least, all newer GHC versions as well, not just GHC 9.10. Also 9.10 is the default for us.
