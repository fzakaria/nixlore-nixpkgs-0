From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: 2.6.0 -> 2.7.0
Date: Wed, 11 Mar 2026 15:59:30 +0000
Message-ID: <498775.c4040277685@nixpkgs.nixlore.dev>
In-Reply-To: <498775@nixpkgs.nixlore.dev>
References: <498775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498775#issuecomment-4040277685
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498775-to-release-25.11 origin/release-25.11
cd .worktree/backport-498775-to-release-25.11
git switch --create backport-498775-to-release-25.11
git cherry-pick -x d380a147a6726101fb40ae1ba4d8e2769226c1bf
```
