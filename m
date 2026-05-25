From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_18.compiler-rt: fix Darwin build
Date: Mon, 25 May 2026 13:33:23 +0000
Message-ID: <523142.c4534667518@nixpkgs.nixlore.dev>
In-Reply-To: <523142@nixpkgs.nixlore.dev>
References: <523142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523142#issuecomment-4534667518
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that libc++ 21 doesn't support Clang 18, won't we still expect LLVM 18 to be broken at least for things involving C++ after this?

Yeah I would assume so.

> (TBH LLVM 18 is overdue for removal and should be dropped. I'd be okay with just marking it broken on Darwin.)

Makes sense to me. Just to clarify, it sounds like you're saying we still want to keep LLVM 18 for the 26.05 release?
