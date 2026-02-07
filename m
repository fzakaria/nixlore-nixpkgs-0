From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffnav: 0.6.0 -> 0.8.2
Date: Sat, 07 Feb 2026 12:58:17 +0000
Message-ID: <485382.c3864474982@nixpkgs.nixlore.dev>
In-Reply-To: <485382@nixpkgs.nixlore.dev>
References: <485382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485382#issuecomment-3864474982
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485382-to-release-25.11 origin/release-25.11
cd .worktree/backport-485382-to-release-25.11
git switch --create backport-485382-to-release-25.11
git cherry-pick -x d254c4a2922f5f0005d678e59a0b209ffe603601 0ff4c4fa881f454289760e7ceaadcc500d9759d9 7a687ff4e28e1fc757bc8239e001d6a11258658d
```
