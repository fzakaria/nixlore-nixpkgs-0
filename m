From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glances: 4.5.0.5 -> 4.5.2
Date: Thu, 02 Apr 2026 15:42:52 +0000
Message-ID: <503276.c4178773866@nixpkgs.nixlore.dev>
In-Reply-To: <503276@nixpkgs.nixlore.dev>
References: <503276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503276#issuecomment-4178773866
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503276-to-release-25.11 origin/release-25.11
cd .worktree/backport-503276-to-release-25.11
git switch --create backport-503276-to-release-25.11
git cherry-pick -x 1c81794ebd04810568aa3fa81e1e5972ad67f4bb 5633be819b3662d500d7f1eb2e2b60df34f23f95
```
