From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephi: 0.10.1 -> 0.11.4
Date: Tue, 17 Nov 2026 09:48:50 +0000
Message-ID: <589399.c6944537415@nixpkgs.nixlore.dev>
In-Reply-To: <589399@nixpkgs.nixlore.dev>
References: <589399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589399#issuecomment-6944537415
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-589399-to-release-26.05 origin/release-26.05
cd .worktree/backport-589399-to-release-26.05
git switch --create backport-589399-to-release-26.05
git cherry-pick -x 4933621154f32e11e4fe002d6bd90ec99fd04389
```
