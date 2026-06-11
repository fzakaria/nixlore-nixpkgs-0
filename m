From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdash: fix source hash
Date: Thu, 11 Jun 2026 09:12:13 +0000
Message-ID: <530639.c4678994516@nixpkgs.nixlore.dev>
In-Reply-To: <530639@nixpkgs.nixlore.dev>
References: <530639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530639#issuecomment-4678994516
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-530639-to-release-25.11 origin/release-25.11
cd .worktree/backport-530639-to-release-25.11
git switch --create backport-530639-to-release-25.11
git cherry-pick -x c517dbed558166e59c5f9e6d863535ee3c6a4ac2 d2784e8ba7886aac8293b0c7077f87148ccb05b5
```
