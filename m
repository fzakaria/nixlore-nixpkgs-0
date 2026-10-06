From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: updates
Date: Tue, 06 Oct 2026 13:56:18 +0000
Message-ID: <567509.c6017829734@nixpkgs.nixlore.dev>
In-Reply-To: <567509@nixpkgs.nixlore.dev>
References: <567509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567509#issuecomment-6017829734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-567509-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-567509-to-staging-26.05
git switch --create backport-567509-to-staging-26.05
git cherry-pick -x 2eac7facfcc012abb60adf45921640fd5d23a528 1e14d5689601f10fb3f8134e8d0fd348ec3ad0ea
```
