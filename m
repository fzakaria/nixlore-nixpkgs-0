From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grayjay: 9 -> 10
Date: Thu, 16 Oct 2025 17:07:41 +0000
Message-ID: <448247.c3411828505@nixpkgs.nixlore.dev>
In-Reply-To: <448247@nixpkgs.nixlore.dev>
References: <448247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448247#issuecomment-3411828505
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448247-to-release-25.05 origin/release-25.05
cd .worktree/backport-448247-to-release-25.05
git switch --create backport-448247-to-release-25.05
git cherry-pick -x 4dab1414088aa779a76d44f1aa13d7999be22082
```
