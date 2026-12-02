From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source2viewer-cli: 21.1 -> 21.2
Date: Wed, 02 Dec 2026 02:57:34 +0000
Message-ID: <595659.c7333376803@nixpkgs.nixlore.dev>
In-Reply-To: <595659@nixpkgs.nixlore.dev>
References: <595659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595659#issuecomment-7333376803
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-595659-to-release-26.11 origin/release-26.11
cd .worktree/backport-595659-to-release-26.11
git switch --create backport-595659-to-release-26.11
git cherry-pick -x 7dfefea937d4ee91d1acee131ba2aecf661ca7cd
```
