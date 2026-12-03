From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: backport fix for CVE-2026-138386
Date: Thu, 03 Dec 2026 02:57:13 +0000
Message-ID: <596444.c7366038556@nixpkgs.nixlore.dev>
In-Reply-To: <596444@nixpkgs.nixlore.dev>
References: <596444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596444#issuecomment-7366038556
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596444-to-release-26.05 origin/release-26.05
cd .worktree/backport-596444-to-release-26.05
git switch --create backport-596444-to-release-26.05
git cherry-pick -x b65023077fe7bae4fe3c22b9047f5d5401e166e9
```
