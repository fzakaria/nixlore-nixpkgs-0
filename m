From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer: 1.4.4 -> 1.4.5; singularity: 4.3.4 -> 4.3.5
Date: Thu, 04 Dec 2025 04:00:07 +0000
Message-ID: <467250.c3609975549@nixpkgs.nixlore.dev>
In-Reply-To: <467250@nixpkgs.nixlore.dev>
References: <467250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467250#issuecomment-3609975549
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467250-to-release-25.11 origin/release-25.11
cd .worktree/backport-467250-to-release-25.11
git switch --create backport-467250-to-release-25.11
git cherry-pick -x e7e9daf3ff8f9f8dd0a604743a8c7ad093e264ca 3bb08e9f62a06e42ab029425a44cc410ea006349
```
