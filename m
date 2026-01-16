From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: backport Rust 1.90+ crash fixes
Date: Fri, 16 Jan 2026 13:02:32 +0000
Message-ID: <464618.c3759934891@nixpkgs.nixlore.dev>
In-Reply-To: <464618@nixpkgs.nixlore.dev>
References: <464618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464618#issuecomment-3759934891
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-464618-to-release-25.11 origin/release-25.11
cd .worktree/backport-464618-to-release-25.11
git switch --create backport-464618-to-release-25.11
git cherry-pick -x 24075e0c393e495c90247d223a5a0563b3059a6b
```
