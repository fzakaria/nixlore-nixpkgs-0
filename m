From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flang: use default llvmPackages, mark LLVM 20 flang broken
Date: Sat, 21 Nov 2026 16:19:27 +0000
Message-ID: <591331.c7065558786@nixpkgs.nixlore.dev>
In-Reply-To: <591331@nixpkgs.nixlore.dev>
References: <591331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591331#issuecomment-7065558786
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the approval!

According to the CI labels, this PR causes no rebuilds on either Linux or Darwin (both 0). Therefore, `master` is the appropriate target according to the nixpkgs contributing guidelines, since changes with a larger impact on the number of rebuilds belong in `staging`.

Since this is also a ZHF fix, it can be included this way before the branch-off.

If you still prefer `staging`, I can of course retarget the PR accordingly.

This text was written by me in German and machine-translated.
