From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-q-cli: 1.12.4 -> 1.12.6
Date: Thu, 24 Jul 2025 06:48:35 +0000
Message-ID: <426667.c3112254249@nixpkgs.nixlore.dev>
In-Reply-To: <426667@nixpkgs.nixlore.dev>
References: <426667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426667#issuecomment-3112254249
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426667-to-release-25.05 origin/release-25.05
cd .worktree/backport-426667-to-release-25.05
git switch --create backport-426667-to-release-25.05
git cherry-pick -x 663bdedb457ce009b2fd414178e027364292462d
```
