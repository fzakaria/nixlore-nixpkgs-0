From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: 7.4.0 -> 7.5.1
Date: Fri, 25 Sep 2026 13:17:59 +0000
Message-ID: <566684.c5833048117@nixpkgs.nixlore.dev>
In-Reply-To: <566684@nixpkgs.nixlore.dev>
References: <566684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566684#issuecomment-5833048117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566684-to-release-26.05 origin/release-26.05
cd .worktree/backport-566684-to-release-26.05
git switch --create backport-566684-to-release-26.05
git cherry-pick -x f2e33f7ac29e8af6cd8524d9be1117d1f22a7756
```
