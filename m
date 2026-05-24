From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.11.14 -> 0.11.15
Date: Sun, 24 May 2026 05:19:19 +0000
Message-ID: <521777.c4527482510@nixpkgs.nixlore.dev>
In-Reply-To: <521777@nixpkgs.nixlore.dev>
References: <521777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521777#issuecomment-4527482510
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521777-to-release-25.11 origin/release-25.11
cd .worktree/backport-521777-to-release-25.11
git switch --create backport-521777-to-release-25.11
git cherry-pick -x 488ba20e42faffbde1262b7f0c8282e608fb75ba
```
