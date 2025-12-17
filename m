From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] super-productivity: 16.5.0 -> 16.5.5
Date: Wed, 17 Dec 2025 12:44:59 +0000
Message-ID: <469944.c3665186557@nixpkgs.nixlore.dev>
In-Reply-To: <469944@nixpkgs.nixlore.dev>
References: <469944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469944#issuecomment-3665186557
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-469944-to-release-25.11 origin/release-25.11
cd .worktree/backport-469944-to-release-25.11
git switch --create backport-469944-to-release-25.11
git cherry-pick -x b94b630c864bd686928cb6f41cfcd0a6cb9f2333 1dd3dc4d2ac8dbcd3124bff3dd2ecbad68d459b8 ced6284b97530cd17542a47eb961e641117100a5
```
