From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.16.18 -> 3.16.19
Date: Fri, 26 Dec 2025 22:10:10 +0000
Message-ID: <473535.c3693417580@nixpkgs.nixlore.dev>
In-Reply-To: <473535@nixpkgs.nixlore.dev>
References: <473535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473535#issuecomment-3693417580
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-473535-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-473535-to-staging-25.11
git switch --create backport-473535-to-staging-25.11
git cherry-pick -x 366422f4913d96fa1fd053f9de38f0baf68cd6ef
```
