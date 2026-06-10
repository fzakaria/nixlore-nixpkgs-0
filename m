From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionshare: 2.6.3 -> 2.6.4
Date: Wed, 10 Jun 2026 01:30:21 +0000
Message-ID: <530043.c4665634361@nixpkgs.nixlore.dev>
In-Reply-To: <530043@nixpkgs.nixlore.dev>
References: <530043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530043#issuecomment-4665634361
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-530043-to-release-25.11 origin/release-25.11
cd .worktree/backport-530043-to-release-25.11
git switch --create backport-530043-to-release-25.11
git cherry-pick -x aeaabce790c1219d1a28cbb7ed20212bd28adc19
```
