From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 8.2.4133.76 -> 8.2.4133.83
Date: Sun, 04 Oct 2026 20:27:54 +0000
Message-ID: <570211.c5984073087@nixpkgs.nixlore.dev>
In-Reply-To: <570211@nixpkgs.nixlore.dev>
References: <570211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570211#issuecomment-5984073087
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-570211-to-release-26.05 origin/release-26.05
cd .worktree/backport-570211-to-release-26.05
git switch --create backport-570211-to-release-26.05
git cherry-pick -x 3aa46e64f959251ee9ed4e440ac8bdfca2e3ccdd
```
