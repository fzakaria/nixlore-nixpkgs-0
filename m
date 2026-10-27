From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: use cacert bundle instead of vendored CakePHP CA bundle
Date: Tue, 27 Oct 2026 19:41:15 +0000
Message-ID: <577804.c6451817069@nixpkgs.nixlore.dev>
In-Reply-To: <577804@nixpkgs.nixlore.dev>
References: <577804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577804#issuecomment-6451817069
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577804-to-release-26.05 origin/release-26.05
cd .worktree/backport-577804-to-release-26.05
git switch --create backport-577804-to-release-26.05
git cherry-pick -x a6e7c2334c43ba7e3e479e56df5b330aaa72c111
```
