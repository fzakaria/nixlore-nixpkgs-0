From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 150.0.7871.181 -> 150.0.7871.186
Date: Thu, 23 Jul 2026 23:59:10 +0000
Message-ID: <545052.c5064708289@nixpkgs.nixlore.dev>
In-Reply-To: <545052@nixpkgs.nixlore.dev>
References: <545052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545052#issuecomment-5064708289
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545052-to-release-26.05 origin/release-26.05
cd .worktree/backport-545052-to-release-26.05
git switch --create backport-545052-to-release-26.05
git cherry-pick -x 36e02b4b99f39abc92a31bcdf2eee1606deb58e3
```
