From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: backport export trie fixes to LLDB 22 and older
Date: Sat, 12 Sep 2026 01:01:49 +0000
Message-ID: <560288.c5642383367@nixpkgs.nixlore.dev>
In-Reply-To: <560288@nixpkgs.nixlore.dev>
References: <560288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560288#issuecomment-5642383367
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-560288-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-560288-to-staging-26.05
git switch --create backport-560288-to-staging-26.05
git cherry-pick -x 53b813b1660e8ae9f62a5334a7bd89b42c7ea752
```
