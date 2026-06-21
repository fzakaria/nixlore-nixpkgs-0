From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.14.3 -> 0.14.5
Date: Sun, 21 Jun 2026 21:00:10 +0000
Message-ID: <533577.c4763274661@nixpkgs.nixlore.dev>
In-Reply-To: <533577@nixpkgs.nixlore.dev>
References: <533577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533577#issuecomment-4763274661
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533577-to-release-26.05 origin/release-26.05
cd .worktree/backport-533577-to-release-26.05
git switch --create backport-533577-to-release-26.05
git cherry-pick -x b14417e49a4ce2b2e17fd887c4e23ed44f0026fa
```
