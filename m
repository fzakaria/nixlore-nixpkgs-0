From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: add patch for gcc 16
Date: Wed, 01 Jul 2026 19:49:22 +0000
Message-ID: <537420.c4859501905@nixpkgs.nixlore.dev>
In-Reply-To: <537420@nixpkgs.nixlore.dev>
References: <537420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537420#issuecomment-4859501905
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my understanding on `fetchpatch` vs. `fetchpatch2` is that `fetchpatch` is preferred where it works, and `fetchpatch2` should be used as a fallback when it doesn't. they each have different failure modes and though the docs say `fetchpatch2`, folks on matrix have said to prefer `fetchpatch` as said.
> 
> as for patch vs. flag: my reason for pulling an upstream patch was that it'd easily tell on itself (i.e. fail loudly) when incorporated upstream, whereas a flag wouldn't, and that's nice. and since it's already merged, it's low-risk. but i don't feel strongly and am happy to switch it; imo `-Werror` is always an anti-pattern for distros anyway.

For the patches, indeed docs do say `should be retrieved using fetchpatch2`, I wasn't sure how strict the docs are about this so that was a little note. Otherwise all good.
