From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: 0-unstable-2026-01-30 -> 0-unstable-2026-02-06
Date: Mon, 16 Feb 2026 21:46:12 +0000
Message-ID: <488209.c3910640954@nixpkgs.nixlore.dev>
In-Reply-To: <488209@nixpkgs.nixlore.dev>
References: <488209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488209#issuecomment-3910640954
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488209-to-release-25.11 origin/release-25.11
cd .worktree/backport-488209-to-release-25.11
git switch --create backport-488209-to-release-25.11
git cherry-pick -x 1910c9c476acb0a1e7f57530a0e7e74aa1d48253
```
