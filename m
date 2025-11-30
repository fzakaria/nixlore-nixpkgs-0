From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sun, 30 Nov 2025 12:16:42 +0000
Message-ID: <445672.rc2573621243@nixpkgs.nixlore.dev>
In-Reply-To: <445672.r3521246889@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.r3521246889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2573621243
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-cross.nix b/pkgs/development/haskell-modules/configuration-cross.nix

I'm unsure about this new commit and why we'd need to add this `configuration-cross.nix` file. I don't see a problem with setting the external interpreter to false explicitly in the default case for these libs.
