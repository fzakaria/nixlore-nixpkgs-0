From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ghcup: deprecate
Date: Wed, 21 Jan 2026 18:08:56 +0000
Message-ID: <481229.rc2713759373@nixpkgs.nixlore.dev>
In-Reply-To: <481229.rc2711746334@nixpkgs.nixlore.dev>
References: <481229@nixpkgs.nixlore.dev> <481229.rc2711746334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481229#discussion_r2713759373
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix

We don't have an alternative place to put them, but they must be guarded behind `config.allowAliases`.
