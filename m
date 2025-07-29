From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lug-helper: 4.1 -> 4.2
Date: Tue, 29 Jul 2025 12:38:47 +0000
Message-ID: <428570.c3132330537@nixpkgs.nixlore.dev>
In-Reply-To: <428570@nixpkgs.nixlore.dev>
References: <428570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428570#issuecomment-3132330537
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428570-to-release-25.05 origin/release-25.05
cd .worktree/backport-428570-to-release-25.05
git switch --create backport-428570-to-release-25.05
git cherry-pick -x beffdea9ee3f00c0160831878579cefb72425820
```
