From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: 7.0.0 -> 7.0.1
Date: Thu, 09 Apr 2026 10:02:08 +0000
Message-ID: <508257.c4213283996@nixpkgs.nixlore.dev>
In-Reply-To: <508257@nixpkgs.nixlore.dev>
References: <508257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508257#issuecomment-4213283996
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-508257-to-release-25.11 origin/release-25.11
cd .worktree/backport-508257-to-release-25.11
git switch --create backport-508257-to-release-25.11
git cherry-pick -x b75283958be1a8e9f84184ddd7afefa9a94007ce
```
