From: "sinrohit-desco" <sinrohit-desco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc984Binary: fix build on systems with older glibc
Date: Mon, 09 Feb 2026 15:42:56 +0000
Message-ID: <488746.c3872509325@nixpkgs.nixlore.dev>
In-Reply-To: <488746@nixpkgs.nixlore.dev>
References: <488746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488746#issuecomment-3872509325
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other ghc/*-binary.nix files probably don't require this because they have `patchShebang` already in different step. Ref: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/ghc/9.0.2-binary.nix#L305-L310
