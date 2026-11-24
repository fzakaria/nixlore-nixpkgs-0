From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.5.7 -> 1.6.0
Date: Tue, 24 Nov 2026 18:18:54 +0000
Message-ID: <592575.c7140468624@nixpkgs.nixlore.dev>
In-Reply-To: <592575@nixpkgs.nixlore.dev>
References: <592575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592575#issuecomment-7140468624
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-592575-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-592575-to-staging-26.05
git switch --create backport-592575-to-staging-26.05
git cherry-pick -x b662f702a44e5f570a1fe74540e4a4d6bedaed87
```
