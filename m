From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: move to by-name
Date: Sat, 06 Jun 2026 18:53:55 +0000
Message-ID: <525978.c4640026014@nixpkgs.nixlore.dev>
In-Reply-To: <525978@nixpkgs.nixlore.dev>
References: <525978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525978#issuecomment-4640026014
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-525978-to-release-26.05 origin/release-26.05
cd .worktree/backport-525978-to-release-26.05
git switch --create backport-525978-to-release-26.05
git cherry-pick -x 77ba176203946529ca5b3f23cfcfe23484726287
```
