From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai: init at 0.175.0
Date: Thu, 04 Sep 2025 08:43:49 +0000
Message-ID: <439443.c3252539737@nixpkgs.nixlore.dev>
In-Reply-To: <439443@nixpkgs.nixlore.dev>
References: <439443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439443#issuecomment-3252539737
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-439443-to-release-25.05 origin/release-25.05
cd .worktree/backport-439443-to-release-25.05
git switch --create backport-439443-to-release-25.05
git cherry-pick -x 20f113f1b194aa4f245bf7d595266c46d7c7b06d
```
