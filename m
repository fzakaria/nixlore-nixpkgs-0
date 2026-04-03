From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrizer: 0.4 -> 0.5
Date: Fri, 03 Apr 2026 19:48:26 +0000
Message-ID: <503497.c4184952450@nixpkgs.nixlore.dev>
In-Reply-To: <503497@nixpkgs.nixlore.dev>
References: <503497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503497#issuecomment-4184952450
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503497-to-release-25.11 origin/release-25.11
cd .worktree/backport-503497-to-release-25.11
git switch --create backport-503497-to-release-25.11
git cherry-pick -x 2938c54e21f89a824f8626bd3f9489ebd0d6960c
```
