From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: 1.4.7 -> 1.4.8
Date: Fri, 12 Jun 2026 14:08:03 +0000
Message-ID: <530973.c4692027778@nixpkgs.nixlore.dev>
In-Reply-To: <530973@nixpkgs.nixlore.dev>
References: <530973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530973#issuecomment-4692027778
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-530973-to-release-26.05 origin/release-26.05
cd .worktree/backport-530973-to-release-26.05
git switch --create backport-530973-to-release-26.05
git cherry-pick -x 5287b701a378aa6235490d8f9e374a5e4b19baf3
```
