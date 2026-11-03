From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] losslesscut: create a custom `updateScript`, 3.68.0 -> 3.69.0
Date: Tue, 03 Nov 2026 07:44:42 +0000
Message-ID: <541784.c6598184978@nixpkgs.nixlore.dev>
In-Reply-To: <541784@nixpkgs.nixlore.dev>
References: <541784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541784#issuecomment-6598184978
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541784-to-release-26.05 origin/release-26.05
cd .worktree/backport-541784-to-release-26.05
git switch --create backport-541784-to-release-26.05
git cherry-pick -x b4d510f2f5ee0c1da180e86ced452ab030e9af2a 9a3fe0ea6407bfd8b70fedf8d8eb236db965718e 6731ab8681619682fbc5f9ac6d99fb800a7c1661
```
