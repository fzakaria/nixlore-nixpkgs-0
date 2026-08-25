From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Tue, 25 Aug 2026 20:03:06 +0000
Message-ID: <549823.c5416032730@nixpkgs.nixlore.dev>
In-Reply-To: <549823@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#issuecomment-5416032730
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a treewide rebuild since the staging-next merge three hours ago (#554614), and everything still builds fine.

As noted in the staging Matrix room, `writeShellApplication` now uses `haskellPackages.ShellCheck` on platforms where GHC is supported. I believe it's best to merge this PR as soon as possible to avoid unnecessary rebuilds. Unless there are further comments or objections, I will merge this PR within 24 hours.
