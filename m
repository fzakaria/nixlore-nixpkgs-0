From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-shear: 1.11.2 -> 1.12.0
Date: Sat, 16 May 2026 03:28:22 +0000
Message-ID: <520692.c4465399739@nixpkgs.nixlore.dev>
In-Reply-To: <520692@nixpkgs.nixlore.dev>
References: <520692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520692#issuecomment-4465399739
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-520692-to-release-25.11 origin/release-25.11
cd .worktree/backport-520692-to-release-25.11
git switch --create backport-520692-to-release-25.11
git cherry-pick -x 143bcbb8c3c7018aba5971aad6826982ae735efc
```
