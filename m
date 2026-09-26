From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.2 -> 1.9.3
Date: Sat, 26 Sep 2026 13:56:10 +0000
Message-ID: <566851.c5846835397@nixpkgs.nixlore.dev>
In-Reply-To: <566851@nixpkgs.nixlore.dev>
References: <566851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566851#issuecomment-5846835397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566851-to-release-26.05 origin/release-26.05
cd .worktree/backport-566851-to-release-26.05
git switch --create backport-566851-to-release-26.05
git cherry-pick -x b8d70ac769f73678a8e486dbc583a9aa2fc27da1
```
