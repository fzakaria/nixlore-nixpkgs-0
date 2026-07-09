From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashy-ui: 4.3.3 -> 4.3.11
Date: Thu, 09 Jul 2026 00:18:38 +0000
Message-ID: <534159.c4920339017@nixpkgs.nixlore.dev>
In-Reply-To: <534159@nixpkgs.nixlore.dev>
References: <534159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534159#issuecomment-4920339017
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534159-to-release-26.05 origin/release-26.05
cd .worktree/backport-534159-to-release-26.05
git switch --create backport-534159-to-release-26.05
git cherry-pick -x a2903322cce6fe51f3cd1640b3fc539cbcfbc4ef
```
