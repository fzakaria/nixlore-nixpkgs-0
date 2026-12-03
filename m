From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.148.0 -> 1.149.0
Date: Thu, 03 Dec 2026 07:54:31 +0000
Message-ID: <596581.c7371576411@nixpkgs.nixlore.dev>
In-Reply-To: <596581@nixpkgs.nixlore.dev>
References: <596581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596581#issuecomment-7371576411
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-596581-to-release-26.11 origin/release-26.11
cd .worktree/backport-596581-to-release-26.11
git switch --create backport-596581-to-release-26.11
git cherry-pick -x 28138a79fdc867c5e617aaed1454f038e649aecb
```
