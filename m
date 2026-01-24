From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.3.0 -> 1.3.1
Date: Sat, 24 Jan 2026 23:05:50 +0000
Message-ID: <475590.c3795678308@nixpkgs.nixlore.dev>
In-Reply-To: <475590@nixpkgs.nixlore.dev>
References: <475590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475590#issuecomment-3795678308
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475590-to-release-25.11 origin/release-25.11
cd .worktree/backport-475590-to-release-25.11
git switch --create backport-475590-to-release-25.11
git cherry-pick -x f0cdc1d033fff25dd1eabc9ff3990564ba1d7414
```
