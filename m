From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Tue, 16 Sep 2025 16:15:20 +0000
Message-ID: <439258.c3299470590@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3299470590
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, yoinking the GHC 9.6.6 package from Debian worked. `haskell.compiler.ghc98` and `haskell.packages.ghc98.ShellCheck` build, and shellcheck works. Will sort some changes into separate commits and push everything in abit.
