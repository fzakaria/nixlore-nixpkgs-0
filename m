From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312: 3.12.11 -> 3.12.12
Date: Fri, 10 Oct 2025 09:34:00 +0000
Message-ID: <450493.c3389079291@nixpkgs.nixlore.dev>
In-Reply-To: <450493@nixpkgs.nixlore.dev>
References: <450493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450493#issuecomment-3389079291
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-450493-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-450493-to-staging-25.05
git switch --create backport-450493-to-staging-25.05
git cherry-pick -x 236ccf8c358ec7cceb0f6427047a012ac4482d66
```
