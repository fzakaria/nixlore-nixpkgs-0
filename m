From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_5: 5.2.13 -> 5.2.14
Date: Tue, 05 May 2026 16:06:00 +0000
Message-ID: <516922.c4380974470@nixpkgs.nixlore.dev>
In-Reply-To: <516922@nixpkgs.nixlore.dev>
References: <516922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516922#issuecomment-4380974470
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-516922-to-release-25.11 origin/release-25.11
cd .worktree/backport-516922-to-release-25.11
git switch --create backport-516922-to-release-25.11
git cherry-pick -x 546fc8040a1d275759750013c8ff0925f28a39a2
```
