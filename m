From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 145.0.7632.159 -> 146.0.7680.71
Date: Wed, 11 Mar 2026 12:40:58 +0000
Message-ID: <498647.c4038949548@nixpkgs.nixlore.dev>
In-Reply-To: <498647@nixpkgs.nixlore.dev>
References: <498647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498647#issuecomment-4038949548
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498647-to-release-25.11 origin/release-25.11
cd .worktree/backport-498647-to-release-25.11
git switch --create backport-498647-to-release-25.11
git cherry-pick -x eaa0c356d05d8df7d038866ce048ea0e6491cb12
```
