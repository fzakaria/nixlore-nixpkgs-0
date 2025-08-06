From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.20.2 -> 0.20.3
Date: Wed, 06 Aug 2025 11:44:41 +0000
Message-ID: <428984.c3159820225@nixpkgs.nixlore.dev>
In-Reply-To: <428984@nixpkgs.nixlore.dev>
References: <428984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428984#issuecomment-3159820225
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428984-to-release-25.05 origin/release-25.05
cd .worktree/backport-428984-to-release-25.05
git switch --create backport-428984-to-release-25.05
git cherry-pick -x 137488b80c4eb31270af10735e84e74128c08639
```
