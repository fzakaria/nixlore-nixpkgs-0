From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyparty: 1.20.8 -> 1.20.10
Date: Fri, 27 Feb 2026 21:13:43 +0000
Message-ID: <493955.c3975121285@nixpkgs.nixlore.dev>
In-Reply-To: <493955@nixpkgs.nixlore.dev>
References: <493955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493955#issuecomment-3975121285
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-493955-to-release-25.11 origin/release-25.11
cd .worktree/backport-493955-to-release-25.11
git switch --create backport-493955-to-release-25.11
git cherry-pick -x 2fc395ff8a21aa82a59e5188585a9dfa05710a9a
```
