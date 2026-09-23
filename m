From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davmail: 6.8.1 -> 7.0.0
Date: Wed, 23 Sep 2026 16:09:05 +0000
Message-ID: <566084.c5798313814@nixpkgs.nixlore.dev>
In-Reply-To: <566084@nixpkgs.nixlore.dev>
References: <566084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566084#issuecomment-5798313814
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566084-to-release-26.05 origin/release-26.05
cd .worktree/backport-566084-to-release-26.05
git switch --create backport-566084-to-release-26.05
git cherry-pick -x d972b640eebdbc5d85276cb50a8277142bb97f65
```
