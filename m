From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: 3.6.7 -> 3.6.8
Date: Sun, 15 Feb 2026 17:10:54 +0000
Message-ID: <490500.c3904842622@nixpkgs.nixlore.dev>
In-Reply-To: <490500@nixpkgs.nixlore.dev>
References: <490500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490500#issuecomment-3904842622
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490500-to-release-25.11 origin/release-25.11
cd .worktree/backport-490500-to-release-25.11
git switch --create backport-490500-to-release-25.11
git cherry-pick -x 2ab79e962d104c327ff86922b07133b9570f1460
```
