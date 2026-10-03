From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-ci: Post a comment if PR has conflicts for more than two weeks
Date: Sat, 03 Oct 2026 19:44:22 +0000
Message-ID: <569932.c5972833819@nixpkgs.nixlore.dev>
In-Reply-To: <569932@nixpkgs.nixlore.dev>
References: <569932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569932#issuecomment-5972833819
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/534652 addresses this for _stale_ conflicting PRs; i.e. a PR with conflicts, that also happens to be stale. This aligns well with your "two weeks" qualifier, so that PR probably fixes this.

I'm not sure we'd want to ping _active_ that get conflicts, because that could contribute to notification spam on already active PRs.
