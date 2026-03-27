From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozillavpn: 2.34.1 -> 2.35.0
Date: Fri, 27 Mar 2026 02:55:07 +0000
Message-ID: <503722.c4139788392@nixpkgs.nixlore.dev>
In-Reply-To: <503722@nixpkgs.nixlore.dev>
References: <503722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503722#issuecomment-4139788392
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503722-to-release-25.11 origin/release-25.11
cd .worktree/backport-503722-to-release-25.11
git switch --create backport-503722-to-release-25.11
git cherry-pick -x 1b5c063a34bd63cc72944e2f160d8f1c9d45640b
```
