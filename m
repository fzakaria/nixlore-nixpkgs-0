From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.43.0 -> 0.44.0
Date: Thu, 11 Jun 2026 14:42:50 +0000
Message-ID: <530497.c4681770851@nixpkgs.nixlore.dev>
In-Reply-To: <530497@nixpkgs.nixlore.dev>
References: <530497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530497#issuecomment-4681770851
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-530497-to-release-25.11 origin/release-25.11
cd .worktree/backport-530497-to-release-25.11
git switch --create backport-530497-to-release-25.11
git cherry-pick -x 65bceff58e845d973750290dbbb6571c32f0f396
```
