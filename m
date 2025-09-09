From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Fix build
Date: Tue, 09 Sep 2025 10:36:20 +0000
Message-ID: <441171.rc2332999637@nixpkgs.nixlore.dev>
In-Reply-To: <441171.patch.b503007d8409@nixpkgs.nixlore.dev>
References: <441171@nixpkgs.nixlore.dev> <441171.patch.b503007d8409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441171#discussion_r2332999637
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

Please rebase and re-create hackage-packages.nix - there are still left-overs from #441179 in there, which show up in nixpkgs-review results.
