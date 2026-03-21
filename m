From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 26.02 -> 26.03
Date: Sat, 21 Mar 2026 12:02:15 +0000
Message-ID: <500456.c4103192449@nixpkgs.nixlore.dev>
In-Reply-To: <500456@nixpkgs.nixlore.dev>
References: <500456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500456#issuecomment-4103192449
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-500456-to-release-25.11 origin/release-25.11
cd .worktree/backport-500456-to-release-25.11
git switch --create backport-500456-to-release-25.11
git cherry-pick -x 308ca12c918d04312a4dc6c3f3929a1df7191e61
```
