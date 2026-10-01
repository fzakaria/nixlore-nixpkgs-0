From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: 2.7.0 -> 2.7.1
Date: Thu, 01 Oct 2026 18:08:19 +0000
Message-ID: <569042.c5937515711@nixpkgs.nixlore.dev>
In-Reply-To: <569042@nixpkgs.nixlore.dev>
References: <569042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569042#issuecomment-5937515711
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569042-to-release-26.05 origin/release-26.05
cd .worktree/backport-569042-to-release-26.05
git switch --create backport-569042-to-release-26.05
git cherry-pick -x 945798193a64dc4d7ecd2bdee4895cc4b161f652
```
