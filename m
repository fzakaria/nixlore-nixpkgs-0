From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 25.11.6 -> 25.12.1
Date: Wed, 07 Jan 2026 17:25:16 +0000
Message-ID: <476783.c3719934429@nixpkgs.nixlore.dev>
In-Reply-To: <476783@nixpkgs.nixlore.dev>
References: <476783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476783#issuecomment-3719934429
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-476783-to-release-25.11 origin/release-25.11
cd .worktree/backport-476783-to-release-25.11
git switch --create backport-476783-to-release-25.11
git cherry-pick -x 07aae0a57a40d7640e82714803af6809564f4787
```
