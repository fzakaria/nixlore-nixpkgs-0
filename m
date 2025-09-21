From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ihp-openai: unbreak
Date: Sun, 21 Sep 2025 20:41:42 +0000
Message-ID: <445026.rc2366385299@nixpkgs.nixlore.dev>
In-Reply-To: <445026.patch.579cafc7a488@nixpkgs.nixlore.dev>
References: <445026@nixpkgs.nixlore.dev> <445026.patch.579cafc7a488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445026#discussion_r2366385299
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

Updating this file manually won't work.

If you want to unbreak this on `staging-next`, you will have to jailbreak or patch it or so - and target 'staging-next`. If you want to unbreak it on `haskell-updates` only, then it would be enough to add you as maintainer here and remove it from the broken list (without actually updating it).

The next bump of hackage is just a merge away in #445051.
