From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypdf: 6.18.0 -> 6.18.1
Date: Sat, 12 Sep 2026 15:47:03 +0000
Message-ID: <562334.c5646932952@nixpkgs.nixlore.dev>
In-Reply-To: <562334@nixpkgs.nixlore.dev>
References: <562334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562334#issuecomment-5646932952
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-562334-to-release-26.05 origin/release-26.05
cd .worktree/backport-562334-to-release-26.05
git switch --create backport-562334-to-release-26.05
git cherry-pick -x 22a619cfadb8bce31ea09f99c8c59afecc3ccc69 80afa7a226ca811d3c52c01ed0c71c67ac4d8a36
```
