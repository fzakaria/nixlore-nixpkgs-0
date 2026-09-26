From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2026.7.1 -> 2026.8.0
Date: Sat, 26 Sep 2026 14:33:19 +0000
Message-ID: <556752.c5847092121@nixpkgs.nixlore.dev>
In-Reply-To: <556752@nixpkgs.nixlore.dev>
References: <556752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556752#issuecomment-5847092121
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556752-to-release-26.05 origin/release-26.05
cd .worktree/backport-556752-to-release-26.05
git switch --create backport-556752-to-release-26.05
git cherry-pick -x bf1b9393620b98d45bd2e1f7e568385ddeacc474 231356700c77e27ef5750b325aa7c56b64d35f86 0ad08425d206e052f95a3fa756538904738b1c0a
```
