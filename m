From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 155.0.8059.84 -> 156.0.8078.47
Date: Thu, 22 Oct 2026 11:47:26 +0000
Message-ID: <576960.c6339973300@nixpkgs.nixlore.dev>
In-Reply-To: <576960@nixpkgs.nixlore.dev>
References: <576960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576960#issuecomment-6339973300
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576960-to-release-26.05 origin/release-26.05
cd .worktree/backport-576960-to-release-26.05
git switch --create backport-576960-to-release-26.05
git cherry-pick -x f69104be186364293038584d43bb8d2af6be67aa
```
