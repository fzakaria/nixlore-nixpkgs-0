From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud updates
Date: Thu, 15 Oct 2026 17:08:07 +0000
Message-ID: <574368.c6197801816@nixpkgs.nixlore.dev>
In-Reply-To: <574368@nixpkgs.nixlore.dev>
References: <574368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574368#issuecomment-6197801816
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574368-to-release-26.05 origin/release-26.05
cd .worktree/backport-574368-to-release-26.05
git switch --create backport-574368-to-release-26.05
git cherry-pick -x 8f794bfe4b59a3fa389d8b563bcaa3750b32bcf5 9d354323ee8ecdc289e6b7120331a3e9a730297f b2437375ec7f6f91f1d952c438d6c81144e23d33 2f65811676e7332b84d6a627a76ed44c99ae1195
```
