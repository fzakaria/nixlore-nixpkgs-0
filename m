From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump_syms: 2.3.6 -> 2.3.7
Date: Thu, 12 Mar 2026 00:44:48 +0000
Message-ID: <498888.c4043140695@nixpkgs.nixlore.dev>
In-Reply-To: <498888@nixpkgs.nixlore.dev>
References: <498888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498888#issuecomment-4043140695
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498888-to-release-25.11 origin/release-25.11
cd .worktree/backport-498888-to-release-25.11
git switch --create backport-498888-to-release-25.11
git cherry-pick -x 7dd3eb9356d10b96666dfc4a1c089cf5bd268058
```
