From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 5.5 -> 5.5-unstable-2026-01-20
Date: Fri, 23 Jan 2026 05:14:11 +0000
Message-ID: <482548.c3788298195@nixpkgs.nixlore.dev>
In-Reply-To: <482548@nixpkgs.nixlore.dev>
References: <482548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482548#issuecomment-3788298195
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-482548-to-release-25.11 origin/release-25.11
cd .worktree/backport-482548-to-release-25.11
git switch --create backport-482548-to-release-25.11
git cherry-pick -x 15ebb1a8d3a8723f135db048e4293b7ac7bd58ad
```
