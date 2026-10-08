From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writefreely: 0.17.0 -> 0.17.1
Date: Thu, 08 Oct 2026 17:35:37 +0000
Message-ID: <546200.c6065547285@nixpkgs.nixlore.dev>
In-Reply-To: <546200@nixpkgs.nixlore.dev>
References: <546200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546200#issuecomment-6065547285
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546200-to-release-26.05 origin/release-26.05
cd .worktree/backport-546200-to-release-26.05
git switch --create backport-546200-to-release-26.05
git cherry-pick -x 07f7151e612ec0ea485da38cea83de7c6adedb68
```
