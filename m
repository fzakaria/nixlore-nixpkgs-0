From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: 2025_09_11.6cbcccc -> 2025_09_19.623dbf6
Date: Sun, 26 Oct 2025 13:41:36 +0000
Message-ID: <446823.c3448554080@nixpkgs.nixlore.dev>
In-Reply-To: <446823@nixpkgs.nixlore.dev>
References: <446823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446823#issuecomment-3448554080
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-446823-to-release-25.05 origin/release-25.05
cd .worktree/backport-446823-to-release-25.05
git switch --create backport-446823-to-release-25.05
git cherry-pick -x 8f3e743e2ee6695666737e8709bb593ef6fa4756
```
