From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.6.9 -> 3.6.10
Date: Thu, 12 Mar 2026 00:39:24 +0000
Message-ID: <497377.c4043120253@nixpkgs.nixlore.dev>
In-Reply-To: <497377@nixpkgs.nixlore.dev>
References: <497377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497377#issuecomment-4043120253
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497377-to-release-25.11 origin/release-25.11
cd .worktree/backport-497377-to-release-25.11
git switch --create backport-497377-to-release-25.11
git cherry-pick -x ec23e8451b5cde3a2a73a1db5f93d81df2cdfd49
```
