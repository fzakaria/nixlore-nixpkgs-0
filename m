From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.psycopg2: 2.9.10 -> 2.9.11
Date: Sun, 19 Oct 2025 14:10:29 +0000
Message-ID: <453494.c3419698237@nixpkgs.nixlore.dev>
In-Reply-To: <453494@nixpkgs.nixlore.dev>
References: <453494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453494#issuecomment-3419698237
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > duplicate of #453489   #453489 的重复项
> > 
> > 
> > That pr has a incorrect branch. Staging should be used if it causes big rebuilds for hydra.该 pr 的分支不正确。如果它导致 Hydra 进行大规模重建，则应使用暂存。
> 
> Thanks! I'm confused though - the bot labeled this PR with **501+ rebuilds** for both Linux and Darwin and said it "should normally target the staging branches." Should I follow the bot's recommendation or is master still appropriate? Want to make sure I understand the policy correctly.

Did you try running a build to see how many rebuilds?
