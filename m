From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotenberg: 8.36.0 -> 8.40.0
Date: Sat, 14 Nov 2026 20:13:45 +0000
Message-ID: <578403.c6883561348@nixpkgs.nixlore.dev>
In-Reply-To: <578403@nixpkgs.nixlore.dev>
References: <578403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578403#issuecomment-6883561348
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578403-to-release-26.05 origin/release-26.05
cd .worktree/backport-578403-to-release-26.05
git switch --create backport-578403-to-release-26.05
git cherry-pick -x cc0a23e4567a949f024d02e3cb79852059379f43
```
