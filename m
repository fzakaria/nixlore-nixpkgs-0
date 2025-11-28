From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-rs: 0.2.0 -> 0.2.1
Date: Fri, 28 Nov 2025 21:09:47 +0000
Message-ID: <465703.c3590480428@nixpkgs.nixlore.dev>
In-Reply-To: <465703@nixpkgs.nixlore.dev>
References: <465703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465703#issuecomment-3590480428
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-465703-to-release-25.11 origin/release-25.11
cd .worktree/backport-465703-to-release-25.11
git switch --create backport-465703-to-release-25.11
git cherry-pick -x 19860d6c698a754e5c6d269f7541643fbdee780e
```
