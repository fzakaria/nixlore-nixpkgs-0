From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.2.5 -> 0.2.9
Date: Thu, 26 Feb 2026 08:29:51 +0000
Message-ID: <494155.c3964968530@nixpkgs.nixlore.dev>
In-Reply-To: <494155@nixpkgs.nixlore.dev>
References: <494155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494155#issuecomment-3964968530
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494155-to-release-25.11 origin/release-25.11
cd .worktree/backport-494155-to-release-25.11
git switch --create backport-494155-to-release-25.11
git cherry-pick -x bd8da7866bf1db899c2e9196d2e7eb3f24955f69
```
