From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultrastar-creator: 2019-04-23 -> 1.3.1
Date: Sun, 07 Jun 2026 11:30:49 +0000
Message-ID: <513789.c4642368195@nixpkgs.nixlore.dev>
In-Reply-To: <513789@nixpkgs.nixlore.dev>
References: <513789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513789#issuecomment-4642368195
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-513789-to-release-25.11 origin/release-25.11
cd .worktree/backport-513789-to-release-25.11
git switch --create backport-513789-to-release-25.11
git cherry-pick -x 88a6a433d0388aa02ed85407d5a48d992481e6e1 cf4caa0ae2bcc84e505ed8f79aa0343970ba096b
```
