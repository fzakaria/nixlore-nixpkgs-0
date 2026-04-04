From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.27.0 -> 1.27.2
Date: Sat, 04 Apr 2026 19:10:33 +0000
Message-ID: <506516.c4187599788@nixpkgs.nixlore.dev>
In-Reply-To: <506516@nixpkgs.nixlore.dev>
References: <506516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506516#issuecomment-4187599788
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-506516-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-506516-to-staging-25.11
git switch --create backport-506516-to-staging-25.11
git cherry-pick -x 422838552733b01a0c63c6ec06d76a103b8d4fb1
```
