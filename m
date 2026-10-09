From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensearch-dashboards: 3.8.0 -> 3.9.0
Date: Fri, 09 Oct 2026 23:23:04 +0000
Message-ID: <572158.c6090949872@nixpkgs.nixlore.dev>
In-Reply-To: <572158@nixpkgs.nixlore.dev>
References: <572158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572158#issuecomment-6090949872
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-572158-to-release-26.05 origin/release-26.05
cd .worktree/backport-572158-to-release-26.05
git switch --create backport-572158-to-release-26.05
git cherry-pick -x 3e694b224f01179f3ffe966e4a44ad41a30937e4
```
