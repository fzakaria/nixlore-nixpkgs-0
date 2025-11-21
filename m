From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 26.1.1-57288 -> 26.1.2-57293
Date: Fri, 21 Nov 2025 09:44:22 +0000
Message-ID: <463676.c3562209550@nixpkgs.nixlore.dev>
In-Reply-To: <463676@nixpkgs.nixlore.dev>
References: <463676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463676#issuecomment-3562209550
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463676-to-release-25.05 origin/release-25.05
cd .worktree/backport-463676-to-release-25.05
git switch --create backport-463676-to-release-25.05
git cherry-pick -x 318b4a071673f6b15d43de1d21e4ecf7d0e46e82
```
