From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.82.172 -> 1.83.109
Date: Sat, 04 Oct 2025 08:09:53 +0000
Message-ID: <448415.c3368011708@nixpkgs.nixlore.dev>
In-Reply-To: <448415@nixpkgs.nixlore.dev>
References: <448415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448415#issuecomment-3368011708
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448415-to-release-25.05 origin/release-25.05
cd .worktree/backport-448415-to-release-25.05
git switch --create backport-448415-to-release-25.05
git cherry-pick -x 807cd6919afc13c8913d7ea549b4e9797159984b
```
