From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: 7.8.1 -> 7.8.2
Date: Sat, 13 Jun 2026 07:17:54 +0000
Message-ID: <530993.c4697845074@nixpkgs.nixlore.dev>
In-Reply-To: <530993@nixpkgs.nixlore.dev>
References: <530993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530993#issuecomment-4697845074
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-530993-to-release-26.05 origin/release-26.05
cd .worktree/backport-530993-to-release-26.05
git switch --create backport-530993-to-release-26.05
git cherry-pick -x 3ceb28928eee8fe90ab739d697820ffa93910095
```
