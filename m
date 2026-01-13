From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-router: 1.0.73 -> 2.0.0
Date: Tue, 13 Jan 2026 07:27:15 +0000
Message-ID: <479577.c3742480802@nixpkgs.nixlore.dev>
In-Reply-To: <479577@nixpkgs.nixlore.dev>
References: <479577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479577#issuecomment-3742480802
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479577-to-release-25.11 origin/release-25.11
cd .worktree/backport-479577-to-release-25.11
git switch --create backport-479577-to-release-25.11
git cherry-pick -x 96d13f5891ac33d42cb812f29b510af6548a4f6a
```
