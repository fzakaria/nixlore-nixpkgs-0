From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 7.0.3 -> 7.0.4
Date: Tue, 08 Dec 2026 23:32:48 +0000
Message-ID: <599470.c7534719848@nixpkgs.nixlore.dev>
In-Reply-To: <599470@nixpkgs.nixlore.dev>
References: <599470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599470#issuecomment-7534719848
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-599470-to-release-26.05 origin/release-26.05
cd .worktree/backport-599470-to-release-26.05
git switch --create backport-599470-to-release-26.05
git cherry-pick -x 2edd4349ea64da000108126176b22d18af6ab6bf
```
