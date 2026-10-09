From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins-community: 2.3.3 -> 2.4.0
Date: Fri, 09 Oct 2026 23:23:34 +0000
Message-ID: <570335.c6090954801@nixpkgs.nixlore.dev>
In-Reply-To: <570335@nixpkgs.nixlore.dev>
References: <570335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570335#issuecomment-6090954801
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-570335-to-release-26.05 origin/release-26.05
cd .worktree/backport-570335-to-release-26.05
git switch --create backport-570335-to-release-26.05
git cherry-pick -x ade66d275655d428f08e81d7b91562c75d6a417a
```
