From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldpd: 1.0.20 -> 1.0.21
Date: Fri, 15 May 2026 09:37:46 +0000
Message-ID: <500052.c4458683863@nixpkgs.nixlore.dev>
In-Reply-To: <500052@nixpkgs.nixlore.dev>
References: <500052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500052#issuecomment-4458683863
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-500052-to-release-25.11 origin/release-25.11
cd .worktree/backport-500052-to-release-25.11
git switch --create backport-500052-to-release-25.11
git cherry-pick -x 01574c1802efd3aca57eedce89a500eda812cd14
```
