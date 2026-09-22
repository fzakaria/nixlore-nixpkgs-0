From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 3.3.1 -> 3.3.2
Date: Tue, 22 Sep 2026 15:49:44 +0000
Message-ID: <564891.c5779568632@nixpkgs.nixlore.dev>
In-Reply-To: <564891@nixpkgs.nixlore.dev>
References: <564891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564891#issuecomment-5779568632
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564891-to-release-26.05 origin/release-26.05
cd .worktree/backport-564891-to-release-26.05
git switch --create backport-564891-to-release-26.05
git cherry-pick -x 7fab5b517750878ca9408cba2d31ce2ea60c7309
```
