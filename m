From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swiftc: move NixCC flags implementation to its own file
Date: Sun, 22 Nov 2026 13:54:28 +0000
Message-ID: <591734.r6012585419@nixpkgs.nixlore.dev>
In-Reply-To: <591734@nixpkgs.nixlore.dev>
References: <591734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591734#pullrequestreview-6012585419
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

not sure how much it matters but `NixCC.h` isn't self-contained anymore (`llvm/TargetParser/Host.h` and `llvm/TargetParser/Triple.h` dropped while `isWrappedCompilerTarget` uses `llvm::Triple` and `llvm::sys::getDefaultTargetTriple()`)

other than that lgtm

Reviewed-by: ap-1 <ap-1@users.noreply.github.com>
