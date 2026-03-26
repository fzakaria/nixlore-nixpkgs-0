From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.128 -> 0.0.130
Date: Thu, 26 Mar 2026 09:39:31 +0000
Message-ID: <503572.c4133103731@nixpkgs.nixlore.dev>
In-Reply-To: <503572@nixpkgs.nixlore.dev>
References: <503572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503572#issuecomment-4133103731
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503572-to-release-25.11 origin/release-25.11
cd .worktree/backport-503572-to-release-25.11
git switch --create backport-503572-to-release-25.11
git cherry-pick -x cc64fbbd165d8210bf0cc6af3345303550fa15a0
```
