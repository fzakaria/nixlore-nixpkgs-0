From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.56.5 -> 0.57.0
Date: Wed, 23 Sep 2026 08:09:41 +0000
Message-ID: <566051.c5791346147@nixpkgs.nixlore.dev>
In-Reply-To: <566051@nixpkgs.nixlore.dev>
References: <566051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566051#issuecomment-5791346147
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566051-to-release-26.05 origin/release-26.05
cd .worktree/backport-566051-to-release-26.05
git switch --create backport-566051-to-release-26.05
git cherry-pick -x 38c4acf6f19bbdf3820f48e8018e3f89f44cdb58
```
