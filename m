From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hol_light: fix
Date: Wed, 27 May 2026 00:18:34 +0000
Message-ID: <518941.c4550135571@nixpkgs.nixlore.dev>
In-Reply-To: <518941@nixpkgs.nixlore.dev>
References: <518941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518941#issuecomment-4550135571
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518941-to-release-25.11 origin/release-25.11
cd .worktree/backport-518941-to-release-25.11
git switch --create backport-518941-to-release-25.11
git cherry-pick -x 823a2a5430b9dd2ab9a5febca9ef1fbea8524bf9
```
