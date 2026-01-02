From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {README.md,.github/*}: remove/replace references to 25.05 release
Date: Fri, 02 Jan 2026 21:58:15 +0000
Message-ID: <476104.c3706292443@nixpkgs.nixlore.dev>
In-Reply-To: <476104@nixpkgs.nixlore.dev>
References: <476104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476104#issuecomment-3706292443
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-476104-to-release-25.11 origin/release-25.11
cd .worktree/backport-476104-to-release-25.11
git switch --create backport-476104-to-release-25.11
git cherry-pick -x a6ec4bf80852ba8a8d7094de80741b1c8281c8ec
```
