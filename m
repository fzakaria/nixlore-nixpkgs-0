From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.3.2 -> 4.3.3
Date: Wed, 07 Jan 2026 17:51:18 +0000
Message-ID: <477720.c3720043981@nixpkgs.nixlore.dev>
In-Reply-To: <477720@nixpkgs.nixlore.dev>
References: <477720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477720#issuecomment-3720043981
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-477720-to-release-25.11 origin/release-25.11
cd .worktree/backport-477720-to-release-25.11
git switch --create backport-477720-to-release-25.11
git cherry-pick -x f3910d1ac9cbc72fab194a22fd2a774c9e0f872f
```
