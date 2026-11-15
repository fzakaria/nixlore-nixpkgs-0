From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.13.5 -> 0.5.13.6
Date: Sun, 15 Nov 2026 21:35:27 +0000
Message-ID: <586709.c6901733664@nixpkgs.nixlore.dev>
In-Reply-To: <586709@nixpkgs.nixlore.dev>
References: <586709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586709#issuecomment-6901733664
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-586709-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-586709-to-staging-26.05
git switch --create backport-586709-to-staging-26.05
git cherry-pick -x 344c855301e9891127a774f0ddf719f4930890c4
```
