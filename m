From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages:_fix_LLVM_18=E2=80=9321_benchmark_?= =?utf-8?q?builds_with_Clang_23?=
Date: Fri, 04 Dec 2026 12:16:19 +0000
Message-ID: <575179.r6188741547@nixpkgs.nixlore.dev>
In-Reply-To: <575179@nixpkgs.nixlore.dev>
References: <575179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575179#pullrequestreview-6188741547
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

sorry for how long it took me to get to this. i tested that the patch applies properly to all four versions, and i built llvm 18 and 21 (the outer ends) on aarch64-darwin on top of llvm 23. thank you so much!!

i'll leave it for just a few more days in case nixos/llvm would like to comment, but happy to merge after that.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
