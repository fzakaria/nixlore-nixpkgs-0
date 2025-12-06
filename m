From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopia: 0.22.2 -> 0.22.3
Date: Sat, 06 Dec 2025 15:20:45 +0000
Message-ID: <467084.c3620568066@nixpkgs.nixlore.dev>
In-Reply-To: <467084@nixpkgs.nixlore.dev>
References: <467084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467084#issuecomment-3620568066
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467084-to-release-25.11 origin/release-25.11
cd .worktree/backport-467084-to-release-25.11
git switch --create backport-467084-to-release-25.11
git cherry-pick -x 3c6c645af3bf940d382a632c6a4da8dabcfd7b1c
```
