From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: filter out nspawn tests on darwin
Date: Sat, 22 Aug 2026 14:02:14 +0000
Message-ID: <553474.c5380796759@nixpkgs.nixlore.dev>
In-Reply-To: <553474@nixpkgs.nixlore.dev>
References: <553474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553474#issuecomment-5380796759
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-553474-to-release-26.05 origin/release-26.05
cd .worktree/backport-553474-to-release-26.05
git switch --create backport-553474-to-release-26.05
git cherry-pick -x abaaf7dfe3369eaf5247db5012bf8bfe9e04f7ce 5945396ff4c40046b95c2874e4b681a2ac7267f2
```
