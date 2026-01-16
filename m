From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impala: 0.6.0 -> 0.7.2
Date: Fri, 16 Jan 2026 17:27:11 +0000
Message-ID: <475157.c3761066174@nixpkgs.nixlore.dev>
In-Reply-To: <475157@nixpkgs.nixlore.dev>
References: <475157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475157#issuecomment-3761066174
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475157-to-release-25.11 origin/release-25.11
cd .worktree/backport-475157-to-release-25.11
git switch --create backport-475157-to-release-25.11
git cherry-pick -x eb9b80a8dd47311b49a3d6e6457bbbc792113005
```
