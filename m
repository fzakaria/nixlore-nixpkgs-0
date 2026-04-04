From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcerf: 3.2 -> 3.3, adopt
Date: Sat, 04 Apr 2026 03:07:38 +0000
Message-ID: <501402.c4186139343@nixpkgs.nixlore.dev>
In-Reply-To: <501402@nixpkgs.nixlore.dev>
References: <501402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501402#issuecomment-4186139343
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501402-to-release-25.11 origin/release-25.11
cd .worktree/backport-501402-to-release-25.11
git switch --create backport-501402-to-release-25.11
git cherry-pick -x 88fcfc49363178b0b1ddcdc007a7f2f329d371bd 670b93aa9d15442fff6d49981f6eff6beb5f33e1 752d5ff25d495f9aed681cc9098367cf4572c4bf
```
