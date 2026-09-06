From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n98-magerun2: 10.0.1 -> 10.0.2
Date: Sun, 06 Sep 2026 21:39:11 +0000
Message-ID: <560528.c5562356148@nixpkgs.nixlore.dev>
In-Reply-To: <560528@nixpkgs.nixlore.dev>
References: <560528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560528#issuecomment-5562356148
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-560528-to-release-26.05 origin/release-26.05
cd .worktree/backport-560528-to-release-26.05
git switch --create backport-560528-to-release-26.05
git cherry-pick -x 7598a8452dc8356cdf7d19d0533886b11fbdee45
```
