From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.14.3 -> 1.14.4
Date: Sun, 25 Oct 2026 05:15:26 +0000
Message-ID: <578589.c6393816723@nixpkgs.nixlore.dev>
In-Reply-To: <578589@nixpkgs.nixlore.dev>
References: <578589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578589#issuecomment-6393816723
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578589-to-release-26.05 origin/release-26.05
cd .worktree/backport-578589-to-release-26.05
git switch --create backport-578589-to-release-26.05
git cherry-pick -x 029440a6d74ed9a84992966496f0f172533e8afd
```
