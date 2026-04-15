From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 4.5.0 -> 4.6.0
Date: Wed, 15 Apr 2026 06:39:00 +0000
Message-ID: <504328.c4249845582@nixpkgs.nixlore.dev>
In-Reply-To: <504328@nixpkgs.nixlore.dev>
References: <504328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504328#issuecomment-4249845582
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504328-to-release-25.11 origin/release-25.11
cd .worktree/backport-504328-to-release-25.11
git switch --create backport-504328-to-release-25.11
git cherry-pick -x c5f167527b44a51c1e8cdd0e519040092ad31b8f b4113461331edbdef89fc8b591deb354385c0a90
```
