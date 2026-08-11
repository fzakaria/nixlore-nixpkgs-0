From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Tue, 11 Aug 2026 01:57:05 +0000
Message-ID: <550500.c5248148705@nixpkgs.nixlore.dev>
In-Reply-To: <550500@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#issuecomment-5248148705
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. We ran into the same issue on the backport; I suppose it makes sense it affects staging branches too.

I'm off to bed now and traveling tomorrow, so we either need patience or someone else to fix/sync/revert.

In future, when renaming files where a default-branch workflow references files in the trusted base branch, we may need a transitionary fallback to the old filename. That way we can smooth over these synchronisation issues better.
