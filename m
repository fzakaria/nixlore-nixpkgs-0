From: "amaanq" <amaanq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: default to 64KB page size on ppc64 and add overridable `pageSizeKiB`
Date: Tue, 10 Mar 2026 05:32:54 +0000
Message-ID: <498442.c4028810286@nixpkgs.nixlore.dev>
In-Reply-To: <498442@nixpkgs.nixlore.dev>
References: <498442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498442#issuecomment-4028810286
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I was building this on Arch POWER which _does_ use 64kb pages... ([see here](https://github.com/kth5/archpower/blob/master/kernels/powerpc/linux-ppc64/config#L543-L544)). Since we use 4k pages I guess this could be closed but it was a little annoying to debug this (I'm trying to build a ppc64be iso to install :)) 


> Btw: Feel free to CC me on powerpc64-related PRs - I'm p much _the_ person that works on & maintains our (native) support for it, and my _(ooooooold)_ machine is building stuff 24/7.

Are you on Matrix? Might be easy to just dm about ppc-related stuff if you're the go-to person :) 

Edit: Just saw the exotic nix targets matrix....will join that
