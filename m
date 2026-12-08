From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 8.1.3 -> 8.1.4
Date: Tue, 08 Dec 2026 09:11:09 +0000
Message-ID: <598767.c7511943132@nixpkgs.nixlore.dev>
In-Reply-To: <598767@nixpkgs.nixlore.dev>
References: <598767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598767#issuecomment-7511943132
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-598767-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-598767-to-staging-26.05
git switch --create backport-598767-to-staging-26.05
git cherry-pick -x 781d5a4ef980a6f0b51fab2bd8c6af6940e499a6
```
