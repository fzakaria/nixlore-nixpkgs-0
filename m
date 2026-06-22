From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.30.0 -> 1.30.1
Date: Mon, 22 Jun 2026 15:18:10 +0000
Message-ID: <528049.c4769876332@nixpkgs.nixlore.dev>
In-Reply-To: <528049@nixpkgs.nixlore.dev>
References: <528049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528049#issuecomment-4769876332
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528049-to-release-26.05 origin/release-26.05
cd .worktree/backport-528049-to-release-26.05
git switch --create backport-528049-to-release-26.05
git cherry-pick -x fc5a4186be38d79986197669f75df662c8897266
```
