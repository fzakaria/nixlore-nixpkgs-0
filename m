From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-absorb: 0.8.0 -> 0.9.0
Date: Sat, 14 Feb 2026 09:00:44 +0000
Message-ID: <490320.c3901522669@nixpkgs.nixlore.dev>
In-Reply-To: <490320@nixpkgs.nixlore.dev>
References: <490320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490320#issuecomment-3901522669
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490320-to-release-25.11 origin/release-25.11
cd .worktree/backport-490320-to-release-25.11
git switch --create backport-490320-to-release-25.11
git cherry-pick -x c9837d54e4e171f117a8deda42ff234f4ce71398
```
