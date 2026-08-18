From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-meta: 26.06 -> 26.07
Date: Tue, 18 Aug 2026 04:08:02 +0000
Message-ID: <542590.c5323475911@nixpkgs.nixlore.dev>
In-Reply-To: <542590@nixpkgs.nixlore.dev>
References: <542590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542590#issuecomment-5323475911
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542590-to-release-26.05 origin/release-26.05
cd .worktree/backport-542590-to-release-26.05
git switch --create backport-542590-to-release-26.05
git cherry-pick -x c9347500b2ff6ebeb265a8fa0fb781da684b817d
```
