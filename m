From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 5.0.3 -> 5.0.5
Date: Thu, 04 Jun 2026 18:15:05 +0000
Message-ID: <518133.c4624919743@nixpkgs.nixlore.dev>
In-Reply-To: <518133@nixpkgs.nixlore.dev>
References: <518133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518133#issuecomment-4624919743
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-518133-to-release-26.05 origin/release-26.05
cd .worktree/backport-518133-to-release-26.05
git switch --create backport-518133-to-release-26.05
git cherry-pick -x f1166e64b68af1f20bfeda13c871db80642178ee
```
