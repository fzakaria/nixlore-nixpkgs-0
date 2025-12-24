From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmtogeojson: regnerate lockfile, run tests
Date: Wed, 24 Dec 2025 02:35:16 +0000
Message-ID: <466677.c3688459442@nixpkgs.nixlore.dev>
In-Reply-To: <466677@nixpkgs.nixlore.dev>
References: <466677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466677#issuecomment-3688459442
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-466677-to-release-25.05 origin/release-25.05
cd .worktree/backport-466677-to-release-25.05
git switch --create backport-466677-to-release-25.05
git cherry-pick -x 18d2bcef8042ef5d1af94349537df6931650c181
```
