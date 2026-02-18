From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 2.4.31 -> 2.5.17
Date: Wed, 18 Feb 2026 20:39:33 +0000
Message-ID: <491597.c3923099367@nixpkgs.nixlore.dev>
In-Reply-To: <491597@nixpkgs.nixlore.dev>
References: <491597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491597#issuecomment-3923099367
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491597-to-release-25.11 origin/release-25.11
cd .worktree/backport-491597-to-release-25.11
git switch --create backport-491597-to-release-25.11
git cherry-pick -x 68f5f7f5d8d2e415bcf2749e316331f72ef679d8
```
