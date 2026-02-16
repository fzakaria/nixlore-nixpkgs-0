From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 16 Feb 2026 22:25:46 +0000
Message-ID: <445672.c3910757904@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#issuecomment-3910757904
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.ucrt64.haskell.packages.ghc912.th-orphans` builds as of #479902 
`pkgsCross.raspberryPi.haskell.packages.ghc912.th-orphans` also builds, though 9.10 and 9.14 output LLVM errors
