From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: 15.4.0 -> 15.5.1
Date: Sun, 27 Sep 2026 17:23:12 +0000
Message-ID: <567216.c5858069138@nixpkgs.nixlore.dev>
In-Reply-To: <567216@nixpkgs.nixlore.dev>
References: <567216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567216#issuecomment-5858069138
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567216-to-release-26.05 origin/release-26.05
cd .worktree/backport-567216-to-release-26.05
git switch --create backport-567216-to-release-26.05
git cherry-pick -x a29dbc255c9c0d3c825689a849f926665053ca61
```
