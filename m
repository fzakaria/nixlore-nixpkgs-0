From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: 6.4.breeze6.4.0 -> 6.5
Date: Fri, 06 Feb 2026 06:28:20 +0000
Message-ID: <487530.c3858282191@nixpkgs.nixlore.dev>
In-Reply-To: <487530@nixpkgs.nixlore.dev>
References: <487530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487530#issuecomment-3858282191
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487530-to-release-25.11 origin/release-25.11
cd .worktree/backport-487530-to-release-25.11
git switch --create backport-487530-to-release-25.11
git cherry-pick -x ec672f4b71bc9127723a9635c6dbee8dabc1339a
```
