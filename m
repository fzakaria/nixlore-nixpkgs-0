From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 1.0.67 -> 1.0.69
Date: Fri, 08 Aug 2025 12:39:41 +0000
Message-ID: <431362.c3167750799@nixpkgs.nixlore.dev>
In-Reply-To: <431362@nixpkgs.nixlore.dev>
References: <431362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431362#issuecomment-3167750799
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431362-to-release-25.05 origin/release-25.05
cd .worktree/backport-431362-to-release-25.05
git switch --create backport-431362-to-release-25.05
git cherry-pick -x 76fcdf42745b4034eae512a5f61e6389160dd96a
```
