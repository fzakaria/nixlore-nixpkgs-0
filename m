From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: 6.18.9 -> 6.18.12
Date: Thu, 19 Feb 2026 11:22:09 +0000
Message-ID: <491962.c3926608254@nixpkgs.nixlore.dev>
In-Reply-To: <491962@nixpkgs.nixlore.dev>
References: <491962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491962#issuecomment-3926608254
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491962-to-release-25.11 origin/release-25.11
cd .worktree/backport-491962-to-release-25.11
git switch --create backport-491962-to-release-25.11
git cherry-pick -x 688a07795cc78e5da6fb7b0db1d323e14d3e5da5
```
