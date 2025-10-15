From: "alexstaeding" <alexstaeding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghc_filesystem
Date: Wed, 15 Oct 2025 08:31:57 +0000
Message-ID: <451580.c3405200070@nixpkgs.nixlore.dev>
In-Reply-To: <451580@nixpkgs.nixlore.dev>
References: <451580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451580#issuecomment-3405200070
X-GitHub-Login: alexstaeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-bisect points to https://github.com/NixOS/nixpkgs/commit/cabe58b6d6921a523307426616f6cd5c94d65079 from #407738

```
Bisecting: 1 revision left to test after this (roughly 1 step)
[deb4234fc197cd142ce26b0138a3026abbc0be03] rust: track latest LLVM to simplify version bumps
running 'nix' 'build' '.#ghc_filesystem'
Bisecting: 0 revisions left to test after this (roughly 0 steps)
[d55bbdcbf5324cb65f773174f0757fb68eaccaad] llvmPackages_20.libclc: rebase use-default-paths patch
running 'nix' 'build' '.#ghc_filesystem'
cabe58b6d6921a523307426616f6cd5c94d65079 is the first bad commit
```
