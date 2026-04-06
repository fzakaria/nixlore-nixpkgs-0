From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.8.5 -> 0.8.6
Date: Mon, 06 Apr 2026 22:46:26 +0000
Message-ID: <505191.c4195420676@nixpkgs.nixlore.dev>
In-Reply-To: <505191@nixpkgs.nixlore.dev>
References: <505191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505191#issuecomment-4195420676
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-505191-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-505191-to-staging-25.11
git switch --create backport-505191-to-staging-25.11
git cherry-pick -x c4fbdb63edb66f1ea0548686bcc6090d023a0849
```
