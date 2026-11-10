From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.56.0 -> 2.56.1
Date: Tue, 10 Nov 2026 21:32:28 +0000
Message-ID: <586339.c6779816694@nixpkgs.nixlore.dev>
In-Reply-To: <586339@nixpkgs.nixlore.dev>
References: <586339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586339#issuecomment-6779816694
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-586339-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-586339-to-staging-26.05
git switch --create backport-586339-to-staging-26.05
git cherry-pick -x e1bbd48f877b8517a500e2369b03eb689cee2865
```
