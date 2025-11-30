From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghc (armv7l cross)
Date: Sun, 30 Nov 2025 17:25:33 +0000
Message-ID: <466116.c3592894926@nixpkgs.nixlore.dev>
In-Reply-To: <466116@nixpkgs.nixlore.dev>
References: <466116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466116#issuecomment-3592894926
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @emilazy since our opt wrapper seems to have a hickup there.

Seems like we'd need to backport https://github.com/llvm/llvm-project/pull/166329 to LLVM 20 or upgrade to LLVM 21 and apply https://github.com/llvm/llvm-project/pull/168380.
