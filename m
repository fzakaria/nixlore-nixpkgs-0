From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgphoto2: 2.5.33 -> 2.5.34
Date: Wed, 03 Jun 2026 06:02:42 +0000
Message-ID: <526032.c4609553926@nixpkgs.nixlore.dev>
In-Reply-To: <526032@nixpkgs.nixlore.dev>
References: <526032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526032#issuecomment-4609553926
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-526032-to-release-25.11 origin/release-25.11
cd .worktree/backport-526032-to-release-25.11
git switch --create backport-526032-to-release-25.11
git cherry-pick -x c4abdf280b938d083cc0920407c91a0047698c71 0d63ac320c3f9409b0bd6df56dfeb84f45a1643c ca1039b26670a845f74fef44d26ee54129524e08
```
