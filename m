From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.25.1 -> 1.26.0
Date: Sat, 03 Oct 2026 19:17:12 +0000
Message-ID: <569622.c5972626579@nixpkgs.nixlore.dev>
In-Reply-To: <569622@nixpkgs.nixlore.dev>
References: <569622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569622#issuecomment-5972626579
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569622-to-release-26.05 origin/release-26.05
cd .worktree/backport-569622-to-release-26.05
git switch --create backport-569622-to-release-26.05
git cherry-pick -x 64ac110d63df7667e1b275ef03a79a607040c7de
```
