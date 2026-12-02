From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomerium: 0.33.4 -> 0.34.2
Date: Wed, 02 Dec 2026 20:15:48 +0000
Message-ID: <594642.c7357467152@nixpkgs.nixlore.dev>
In-Reply-To: <594642@nixpkgs.nixlore.dev>
References: <594642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594642#issuecomment-7357467152
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-594642-to-release-26.11 origin/release-26.11
cd .worktree/backport-594642-to-release-26.11
git switch --create backport-594642-to-release-26.11
git cherry-pick -x 33435b14c2cb987fa4c5638bcda704ceee3e8310
```
