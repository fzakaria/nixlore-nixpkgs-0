From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paretosecurity: 0.3.16 -> 0.3.18
Date: Wed, 20 May 2026 20:01:11 +0000
Message-ID: <522258.c4502162203@nixpkgs.nixlore.dev>
In-Reply-To: <522258@nixpkgs.nixlore.dev>
References: <522258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522258#issuecomment-4502162203
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-522258-to-release-25.11 origin/release-25.11
cd .worktree/backport-522258-to-release-25.11
git switch --create backport-522258-to-release-25.11
git cherry-pick -x 800dcb4733959ba6096592969f38f39707160584
```
