From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-{agent,cli,server}: 3.15.0 -> 3.16.0
Date: Sat, 27 Jun 2026 16:12:27 +0000
Message-ID: <536069.c4819027017@nixpkgs.nixlore.dev>
In-Reply-To: <536069@nixpkgs.nixlore.dev>
References: <536069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536069#issuecomment-4819027017
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-536069-to-release-25.11 origin/release-25.11
cd .worktree/backport-536069-to-release-25.11
git switch --create backport-536069-to-release-25.11
git cherry-pick -x 860fcaec942fac18b299dabcda5dfa443ba83578
```
