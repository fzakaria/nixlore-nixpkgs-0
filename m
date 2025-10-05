From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sun, 05 Oct 2025 09:00:27 +0000
Message-ID: <438559.c3368878287@nixpkgs.nixlore.dev>
In-Reply-To: <438559@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#issuecomment-3368878287
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-438559-to-release-25.05 origin/release-25.05
cd .worktree/backport-438559-to-release-25.05
git switch --create backport-438559-to-release-25.05
git cherry-pick -x 6f066d934bc49b4caf1d181620e40a9e890fca7d 90e7159c559021ac4f4cc1222000f08a91feff69 c283f32d296564fd649ef3ed268c1f1f7b199c49 91a8fee3aaf79348aa2dc1552a29fc1b786c5133
```
