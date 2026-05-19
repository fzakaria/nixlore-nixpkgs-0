From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpeek: 0.2.6 -> 0.2.7
Date: Tue, 19 May 2026 12:55:30 +0000
Message-ID: <521667.c4487939734@nixpkgs.nixlore.dev>
In-Reply-To: <521667@nixpkgs.nixlore.dev>
References: <521667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521667#issuecomment-4487939734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521667-to-release-25.11 origin/release-25.11
cd .worktree/backport-521667-to-release-25.11
git switch --create backport-521667-to-release-25.11
git cherry-pick -x de63eb7a4dd4b5ac07918bbfd624e69503188e90
```
