From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.12.2 -> 1.12.4
Date: Tue, 15 Sep 2026 16:28:31 +0000
Message-ID: <557517.c5684012502@nixpkgs.nixlore.dev>
In-Reply-To: <557517@nixpkgs.nixlore.dev>
References: <557517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557517#issuecomment-5684012502
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-557517-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-557517-to-staging-26.05
git switch --create backport-557517-to-staging-26.05
git cherry-pick -x ae02526138c4334d86b87255fc20b722708ec341
```
