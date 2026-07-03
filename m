From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.4.0 -> 2.4.1
Date: Fri, 03 Jul 2026 15:54:00 +0000
Message-ID: <537713.c4877822487@nixpkgs.nixlore.dev>
In-Reply-To: <537713@nixpkgs.nixlore.dev>
References: <537713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537713#issuecomment-4877822487
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537713-to-release-26.05 origin/release-26.05
cd .worktree/backport-537713-to-release-26.05
git switch --create backport-537713-to-release-26.05
git cherry-pick -x 544d585a05017acdaf6148e6edf846c1eabc38ee
```
