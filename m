From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox: 156.0.1 -> 157.0; 153.3.0esr -> 153.4.0esr; drop 140esr
Date: Mon, 28 Sep 2026 21:17:34 +0000
Message-ID: <567873.c5878798735@nixpkgs.nixlore.dev>
In-Reply-To: <567873@nixpkgs.nixlore.dev>
References: <567873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567873#issuecomment-5878798735
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567873-to-release-26.05 origin/release-26.05
cd .worktree/backport-567873-to-release-26.05
git switch --create backport-567873-to-release-26.05
git cherry-pick -x 36f5f9b26ac4ceda4fc9ac534858ffa5680b82e9 a0a88763be81e0746fa39ab855354f28a4d6a509 b63cad0a552a452bb3384fbfc8a803420c15a86b 64ad630fb161c25f558d7cd3a806442360125b89 1500f776c874972f51f8cdf026020623671fb066
```
