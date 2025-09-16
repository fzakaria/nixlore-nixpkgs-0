From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: 1.11.2 -> 1.11.3
Date: Tue, 16 Sep 2025 21:27:45 +0000
Message-ID: <443206.c3300410157@nixpkgs.nixlore.dev>
In-Reply-To: <443206@nixpkgs.nixlore.dev>
References: <443206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443206#issuecomment-3300410157
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-443206-to-release-25.05 origin/release-25.05
cd .worktree/backport-443206-to-release-25.05
git switch --create backport-443206-to-release-25.05
git cherry-pick -x 58cf0a2b7bf057ed97a04846e5cef002f4086c1c
```
