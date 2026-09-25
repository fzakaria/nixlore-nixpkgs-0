From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2026.516.143833 -> 2026.914.233613
Date: Fri, 25 Sep 2026 20:37:36 +0000
Message-ID: <533497.c5839237888@nixpkgs.nixlore.dev>
In-Reply-To: <533497@nixpkgs.nixlore.dev>
References: <533497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533497#issuecomment-5839237888
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533497-to-release-26.05 origin/release-26.05
cd .worktree/backport-533497-to-release-26.05
git switch --create backport-533497-to-release-26.05
git cherry-pick -x 67d12d2322836fc4b8a797c73033ee68ee948bed 606402b8907604da1233237bc30401f636067faa
```
