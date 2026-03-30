From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmake: 3.0.7 -> 3.0.8
Date: Mon, 30 Mar 2026 02:01:27 +0000
Message-ID: <504325.c4151661138@nixpkgs.nixlore.dev>
In-Reply-To: <504325@nixpkgs.nixlore.dev>
References: <504325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504325#issuecomment-4151661138
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504325-to-release-25.11 origin/release-25.11
cd .worktree/backport-504325-to-release-25.11
git switch --create backport-504325-to-release-25.11
git cherry-pick -x 0f6d5aaf165bf0bec27dec8fb41e4e8b70724b10
```
