From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.6.40 -> 1.6.41
Date: Tue, 19 May 2026 20:12:09 +0000
Message-ID: <497548.c4491634478@nixpkgs.nixlore.dev>
In-Reply-To: <497548@nixpkgs.nixlore.dev>
References: <497548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497548#issuecomment-4491634478
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-497548-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-497548-to-staging-25.11
git switch --create backport-497548-to-staging-25.11
git cherry-pick -x 822c7dfb3d9472fff98732cf9187132cd243513b
```
