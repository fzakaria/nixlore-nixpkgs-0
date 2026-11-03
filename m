From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Tue, 03 Nov 2026 22:49:06 +0000
Message-ID: <582838.c6617466666@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6617466666
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582838-to-release-26.05 origin/release-26.05
cd .worktree/backport-582838-to-release-26.05
git switch --create backport-582838-to-release-26.05
git cherry-pick -x 73120ec5921e9afb22471e885d68651acbf6c619
```
