From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlist: 4.1.8 -> 4.1.9
Date: Tue, 06 Jan 2026 16:24:14 +0000
Message-ID: <477398.c3715354513@nixpkgs.nixlore.dev>
In-Reply-To: <477398@nixpkgs.nixlore.dev>
References: <477398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477398#issuecomment-3715354513
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-477398-to-release-25.11 origin/release-25.11
cd .worktree/backport-477398-to-release-25.11
git switch --create backport-477398-to-release-25.11
git cherry-pick -x 9af622fb632ba7e918b13253ed955b869f1b14ad
```
