From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phylophlan: 3.1.1 -> 3.2.1
Date: Mon, 30 Mar 2026 20:45:38 +0000
Message-ID: <504016.c4158067951@nixpkgs.nixlore.dev>
In-Reply-To: <504016@nixpkgs.nixlore.dev>
References: <504016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504016#issuecomment-4158067951
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @theobori, this was also required: [#503688 (commits)](https://github.com/NixOS/nixpkgs/pull/503688/commits)
> 
> I cherry-picked that merge, but obviously now two files have been changed in this commit. I can revert it so that we have cleaner history, but then the package won't build but it can be merged anyway because the new `master` includes all the fixes.

If I were you, I'd just rebase master onto your branch. Ideally, changes should be limited to phylophlan. Otherwise, I doubt this PR will be merged.
