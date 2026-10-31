From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: fix system CA path
Date: Sat, 31 Oct 2026 02:38:13 +0000
Message-ID: <579209.c6537893893@nixpkgs.nixlore.dev>
In-Reply-To: <579209@nixpkgs.nixlore.dev>
References: <579209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579209#issuecomment-6537893893
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579209-to-release-26.05 origin/release-26.05
cd .worktree/backport-579209-to-release-26.05
git switch --create backport-579209-to-release-26.05
git cherry-pick -x 015ace422930afff3e67b7bdfe736cfc25f1eb6d
```
