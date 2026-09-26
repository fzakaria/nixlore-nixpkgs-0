From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: 11.2.0 -> 11.3.0
Date: Sat, 26 Sep 2026 14:49:34 +0000
Message-ID: <567085.c5847204515@nixpkgs.nixlore.dev>
In-Reply-To: <567085@nixpkgs.nixlore.dev>
References: <567085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567085#issuecomment-5847204515
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567085-to-release-26.05 origin/release-26.05
cd .worktree/backport-567085-to-release-26.05
git switch --create backport-567085-to-release-26.05
git cherry-pick -x 039a9aa75465b26596d42d3878c6caead9ef7b45
```
