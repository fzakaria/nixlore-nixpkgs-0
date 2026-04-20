From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermostLatest: 11.5.1 -> 11.5.3
Date: Mon, 20 Apr 2026 09:15:36 +0000
Message-ID: <511552.c4279325857@nixpkgs.nixlore.dev>
In-Reply-To: <511552@nixpkgs.nixlore.dev>
References: <511552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511552#issuecomment-4279325857
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-511552-to-release-25.11 origin/release-25.11
cd .worktree/backport-511552-to-release-25.11
git switch --create backport-511552-to-release-25.11
git cherry-pick -x dcf8ade6116d53131b46919235dc34ec20d8ae82
```
