From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.82 -> 1.4.83
Date: Mon, 15 Jun 2026 06:11:46 +0000
Message-ID: <531827.c4705062423@nixpkgs.nixlore.dev>
In-Reply-To: <531827@nixpkgs.nixlore.dev>
References: <531827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531827#issuecomment-4705062423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-531827-to-release-25.11 origin/release-25.11
cd .worktree/backport-531827-to-release-25.11
git switch --create backport-531827-to-release-25.11
git cherry-pick -x 79d52c4140d8df686dc7cb1788ab5e805bd7e626
```
