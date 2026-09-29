From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: 8.3.0 -> 8.3.1
Date: Tue, 29 Sep 2026 10:26:47 +0000
Message-ID: <567852.c5888356393@nixpkgs.nixlore.dev>
In-Reply-To: <567852@nixpkgs.nixlore.dev>
References: <567852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567852#issuecomment-5888356393
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567852-to-release-26.05 origin/release-26.05
cd .worktree/backport-567852-to-release-26.05
git switch --create backport-567852-to-release-26.05
git cherry-pick -x c6b6e9a4fbf08d0e03f3ff0a67c1a10145cc37aa
```
