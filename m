From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpac-unstable: 2.4.0-unstable-2026-01-30 -> 26.02.0-unstable-2026-04-29
Date: Wed, 06 May 2026 12:16:21 +0000
Message-ID: <488081.c4387806660@nixpkgs.nixlore.dev>
In-Reply-To: <488081@nixpkgs.nixlore.dev>
References: <488081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488081#issuecomment-4387806660
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488081-to-release-25.11 origin/release-25.11
cd .worktree/backport-488081-to-release-25.11
git switch --create backport-488081-to-release-25.11
git cherry-pick -x b27107bb15bb60b5cfee5b72d718ce85e4ac6c9b
```
