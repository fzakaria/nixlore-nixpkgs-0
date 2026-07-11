From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nextcloud34 & package updates
Date: Sat, 11 Jul 2026 16:09:21 +0000
Message-ID: <536719.c4947482161@nixpkgs.nixlore.dev>
In-Reply-To: <536719@nixpkgs.nixlore.dev>
References: <536719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536719#issuecomment-4947482161
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536719-to-release-26.05 origin/release-26.05
cd .worktree/backport-536719-to-release-26.05
git switch --create backport-536719-to-release-26.05
git cherry-pick -x 9a795032e623e730a7cf50168f9d6e73a2ca7af6 052cec991b12827c83b9e7fb170c885a53614190 3af0f0adf80314aac25c8e129e5c1ef0a46f6b36 a9f6c5d0ad111f05376d54ad2364c6c00e91c32b 666f49bbeb4074bba7bb60935ba001ed53fa0973
```
