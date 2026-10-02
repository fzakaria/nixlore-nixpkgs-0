From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidequest: mark as vulnerable
Date: Fri, 02 Oct 2026 15:15:30 +0000
Message-ID: <564698.c5955440677@nixpkgs.nixlore.dev>
In-Reply-To: <564698@nixpkgs.nixlore.dev>
References: <564698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564698#issuecomment-5955440677
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564698-to-release-26.05 origin/release-26.05
cd .worktree/backport-564698-to-release-26.05
git switch --create backport-564698-to-release-26.05
git cherry-pick -x b30eccf3097cbefde303fc496ef70684d7887658
```
