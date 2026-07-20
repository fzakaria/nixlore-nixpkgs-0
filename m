From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.40 -> 1.0.44
Date: Mon, 20 Jul 2026 18:54:08 +0000
Message-ID: <518770.c5025998558@nixpkgs.nixlore.dev>
In-Reply-To: <518770@nixpkgs.nixlore.dev>
References: <518770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518770#issuecomment-5025998558
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-518770-to-release-26.05 origin/release-26.05
cd .worktree/backport-518770-to-release-26.05
git switch --create backport-518770-to-release-26.05
git cherry-pick -x 8ef691ba0c78f8c47247c4d6a8dcce4335328d58
```
