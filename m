From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: apply LLVM split sections fix unconditionally
Date: Wed, 26 Aug 2026 15:00:42 +0000
Message-ID: <556637.r5032036294@nixpkgs.nixlore.dev>
In-Reply-To: <556637@nixpkgs.nixlore.dev>
References: <556637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556637#pullrequestreview-5032036294
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If split section should also work for the windows target here, we should probably amend the `enableSplitSections` condition to be always true when this patch is applied.
