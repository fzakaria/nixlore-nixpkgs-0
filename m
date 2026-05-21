From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godotPackages.export-template: 4.6.2-stable -> 4.6.3-stable
Date: Thu, 21 May 2026 18:12:10 +0000
Message-ID: <522455.c4511260870@nixpkgs.nixlore.dev>
In-Reply-To: <522455@nixpkgs.nixlore.dev>
References: <522455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522455#issuecomment-4511260870
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-522455-to-release-25.11 origin/release-25.11
cd .worktree/backport-522455-to-release-25.11
git switch --create backport-522455-to-release-25.11
git cherry-pick -x 27ea2dec9c13465584607a5882b1069717ee96e5
```
