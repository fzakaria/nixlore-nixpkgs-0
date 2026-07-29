From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markdownlint-cli2: modernize
Date: Wed, 29 Jul 2026 14:23:15 +0000
Message-ID: <546104.c5119058514@nixpkgs.nixlore.dev>
In-Reply-To: <546104@nixpkgs.nixlore.dev>
References: <546104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546104#issuecomment-5119058514
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546104-to-release-26.05 origin/release-26.05
cd .worktree/backport-546104-to-release-26.05
git switch --create backport-546104-to-release-26.05
git cherry-pick -x 7c57a24f23a5b2d959bf962e9fb09e9ca77ccb17
```
