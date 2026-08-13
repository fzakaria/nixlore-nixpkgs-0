From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Thu, 13 Aug 2026 03:03:02 +0000
Message-ID: <428871.c5275432817@nixpkgs.nixlore.dev>
In-Reply-To: <428871@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#issuecomment-5275432817
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexfmpe Yes, this is unblocked. My ultimate goal is to use this in building against `pkgsCross.ucrtAarch64`. This might enable doing so, but currently the llvm pipeline there is broken. I'm tracking another PR that fixes the compiler-rt-libc packge there.

However, it doesn't preclude this merge from working. This PR stands on its own and allows proper building for Windows with non-gcc tools as-is.
