From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python315: 3.15.0a7 -> 3.15.0b1
Date: Thu, 07 May 2026 21:47:41 +0000
Message-ID: <517817.c4401419028@nixpkgs.nixlore.dev>
In-Reply-To: <517817@nixpkgs.nixlore.dev>
References: <517817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517817#issuecomment-4401419028
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-517817-to-release-25.11 origin/release-25.11
cd .worktree/backport-517817-to-release-25.11
git switch --create backport-517817-to-release-25.11
git cherry-pick -x de92bac9084b9249b02934240202bf9d74a3a9c3
```
