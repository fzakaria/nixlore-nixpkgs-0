From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: 1.6.9 -> 1.7.2
Date: Tue, 01 Dec 2026 22:13:08 +0000
Message-ID: <590584.c7327438240@nixpkgs.nixlore.dev>
In-Reply-To: <590584@nixpkgs.nixlore.dev>
References: <590584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590584#issuecomment-7327438240
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-590584-to-release-26.05 origin/release-26.05
cd .worktree/backport-590584-to-release-26.05
git switch --create backport-590584-to-release-26.05
git cherry-pick -x 8dd8598501b65bcec44df1248a2926dac67b596f
```
