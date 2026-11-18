From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natscli: 0.5.1 -> 0.5.2
Date: Wed, 18 Nov 2026 15:21:37 +0000
Message-ID: <589946.c6982888519@nixpkgs.nixlore.dev>
In-Reply-To: <589946@nixpkgs.nixlore.dev>
References: <589946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589946#issuecomment-6982888519
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-589946-to-release-26.05 origin/release-26.05
cd .worktree/backport-589946-to-release-26.05
git switch --create backport-589946-to-release-26.05
git cherry-pick -x e55565e993c6dfadc0b233a880dff562f1e871c0
```
