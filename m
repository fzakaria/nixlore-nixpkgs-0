From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop offline
Date: Wed, 11 Feb 2026 13:50:22 +0000
Message-ID: <483520.c3884563635@nixpkgs.nixlore.dev>
In-Reply-To: <483520@nixpkgs.nixlore.dev>
References: <483520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483520#issuecomment-3884563635
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483520-to-release-25.11 origin/release-25.11
cd .worktree/backport-483520-to-release-25.11
git switch --create backport-483520-to-release-25.11
git cherry-pick -x e9cfcb3b5d9f5a7a9adca632c602b16fde42eb83
```
