From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Dec 2025 21:42:09 +0000
Message-ID: <439258.rc2632738734@nixpkgs.nixlore.dev>
In-Reply-To: <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2632738734
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix

I don't think we need this if else. This just uses `ghc9103` in both cases.
