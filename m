From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp-bin: drop
Date: Fri, 04 Dec 2026 21:05:55 +0000
Message-ID: <594421.c7424225147@nixpkgs.nixlore.dev>
In-Reply-To: <594421@nixpkgs.nixlore.dev>
References: <594421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594421#issuecomment-7424225147
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-594421-to-release-26.05 origin/release-26.05
cd .worktree/backport-594421-to-release-26.05
git switch --create backport-594421-to-release-26.05
git cherry-pick -x aed803369ae808b62f8c0376083abd45201bd3c2
```
