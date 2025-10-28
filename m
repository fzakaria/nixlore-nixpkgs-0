From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/hardened/patches/6.12: v6.12.43-hardened1 -> v6.12.50-hardened1
Date: Tue, 28 Oct 2025 09:21:41 +0000
Message-ID: <455563.c3455405091@nixpkgs.nixlore.dev>
In-Reply-To: <455563@nixpkgs.nixlore.dev>
References: <455563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455563#issuecomment-3455405091
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455563-to-release-25.05 origin/release-25.05
cd .worktree/backport-455563-to-release-25.05
git switch --create backport-455563-to-release-25.05
git cherry-pick -x b779719b234da3cc28cc9014ae6f6ba2a0879bec
```
