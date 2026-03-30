From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 2.6.21 -> 2.6.22
Date: Mon, 30 Mar 2026 01:21:53 +0000
Message-ID: <504667.c4151568532@nixpkgs.nixlore.dev>
In-Reply-To: <504667@nixpkgs.nixlore.dev>
References: <504667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504667#issuecomment-4151568532
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504667-to-release-25.11 origin/release-25.11
cd .worktree/backport-504667-to-release-25.11
git switch --create backport-504667-to-release-25.11
git cherry-pick -x cae497b5e4f80b9f7a8b70ddb012009539789bec
```
