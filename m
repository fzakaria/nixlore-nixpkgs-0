From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 154.0.8037.97 -> 155.0.8059.39
Date: Wed, 07 Oct 2026 22:57:31 +0000
Message-ID: <571473.c6048547416@nixpkgs.nixlore.dev>
In-Reply-To: <571473@nixpkgs.nixlore.dev>
References: <571473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571473#issuecomment-6048547416
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-571473-to-release-26.05 origin/release-26.05
cd .worktree/backport-571473-to-release-26.05
git switch --create backport-571473-to-release-26.05
git cherry-pick -x f588448286ba4856a05d59fd0013e857c0202fce
```
