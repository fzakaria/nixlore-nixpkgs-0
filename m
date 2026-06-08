From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 6.0.6 -> 6.0.7
Date: Mon, 08 Jun 2026 21:05:22 +0000
Message-ID: <529639.c4653540649@nixpkgs.nixlore.dev>
In-Reply-To: <529639@nixpkgs.nixlore.dev>
References: <529639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529639#issuecomment-4653540649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-529639-to-release-25.11 origin/release-25.11
cd .worktree/backport-529639-to-release-25.11
git switch --create backport-529639-to-release-25.11
git cherry-pick -x 1d82c985ab44d48516d27c7f3ab63ad5ac45ef6b
```
