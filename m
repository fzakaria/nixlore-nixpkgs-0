From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja-desktop: 2.2.2 -> 2.3.0
Date: Wed, 01 Jul 2026 17:05:09 +0000
Message-ID: <519259.c4858090035@nixpkgs.nixlore.dev>
In-Reply-To: <519259@nixpkgs.nixlore.dev>
References: <519259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519259#issuecomment-4858090035
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-519259-to-release-26.05 origin/release-26.05
cd .worktree/backport-519259-to-release-26.05
git switch --create backport-519259-to-release-26.05
git cherry-pick -x 7342b8f9d5f214245fe9cb4f9116f1eb4c4bdc32 1b283d8da5c1b7274e292df12ac7736cf4ceb3df
```
