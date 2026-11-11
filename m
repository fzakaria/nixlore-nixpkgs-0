From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.15.16 -> 1.15.17
Date: Wed, 11 Nov 2026 13:14:32 +0000
Message-ID: <585973.c6796800281@nixpkgs.nixlore.dev>
In-Reply-To: <585973@nixpkgs.nixlore.dev>
References: <585973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585973#issuecomment-6796800281
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-585973-to-release-26.05 origin/release-26.05
cd .worktree/backport-585973-to-release-26.05
git switch --create backport-585973-to-release-26.05
git cherry-pick -x 0438bc3192bcc22ca8443d8f1ae07f1ea4389b9d
```
