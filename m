From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kyverno: adopt
Date: Fri, 10 Apr 2026 21:06:51 +0000
Message-ID: <508665.c4226724702@nixpkgs.nixlore.dev>
In-Reply-To: <508665@nixpkgs.nixlore.dev>
References: <508665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508665#issuecomment-4226724702
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-508665-to-release-25.11 origin/release-25.11
cd .worktree/backport-508665-to-release-25.11
git switch --create backport-508665-to-release-25.11
git cherry-pick -x db5fcaad983d5a08696cb085e01018fce6df8c50
```
