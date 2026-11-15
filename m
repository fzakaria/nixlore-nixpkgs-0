From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittuf: 0.16.0 -> 0.18.0
Date: Sun, 15 Nov 2026 14:18:07 +0000
Message-ID: <588176.c6895885127@nixpkgs.nixlore.dev>
In-Reply-To: <588176@nixpkgs.nixlore.dev>
References: <588176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588176#issuecomment-6895885127
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-588176-to-release-26.05 origin/release-26.05
cd .worktree/backport-588176-to-release-26.05
git switch --create backport-588176-to-release-26.05
git cherry-pick -x a1c3a3c74072e01a14909c52cf0eeb39f1b4fb0d
```
