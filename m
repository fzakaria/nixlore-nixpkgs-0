From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayugram-desktop: 7.0.9 -> 7.2.9
Date: Fri, 09 Oct 2026 10:21:14 +0000
Message-ID: <571310.c6078977005@nixpkgs.nixlore.dev>
In-Reply-To: <571310@nixpkgs.nixlore.dev>
References: <571310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571310#issuecomment-6078977005
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-571310-to-release-26.05 origin/release-26.05
cd .worktree/backport-571310-to-release-26.05
git switch --create backport-571310-to-release-26.05
git cherry-pick -x cad77a1a4ff5245daac19fbe0e91847f0cd7c03d 644ea847dd29b2747a2810bc5fe619c9de121e44
```
