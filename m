From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-singal: 0.17.5 -> 0.18.0
Date: Fri, 16 Jan 2026 13:10:11 +0000
Message-ID: <480563.c3759961199@nixpkgs.nixlore.dev>
In-Reply-To: <480563@nixpkgs.nixlore.dev>
References: <480563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480563#issuecomment-3759961199
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-480563-to-release-25.11 origin/release-25.11
cd .worktree/backport-480563-to-release-25.11
git switch --create backport-480563-to-release-25.11
git cherry-pick -x 849e732d9003d114721151955b39b26494545ca9
```
