From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: 2026.9.28 -> 2026.11.30
Date: Tue, 08 Dec 2026 15:54:47 +0000
Message-ID: <595362.c7522555902@nixpkgs.nixlore.dev>
In-Reply-To: <595362@nixpkgs.nixlore.dev>
References: <595362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595362#issuecomment-7522555902
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-595362-to-release-26.05 origin/release-26.05
cd .worktree/backport-595362-to-release-26.05
git switch --create backport-595362-to-release-26.05
git cherry-pick -x 84fc18dee30a1b06d82037145586f6b5235cfa7e
```
