From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Tue, 03 Nov 2026 17:08:01 +0000
Message-ID: <546052.c6610466079@nixpkgs.nixlore.dev>
In-Reply-To: <546052@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#issuecomment-6610466079
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546052-to-release-26.05 origin/release-26.05
cd .worktree/backport-546052-to-release-26.05
git switch --create backport-546052-to-release-26.05
git cherry-pick -x 6d0503d78755d34bd1ee5fea1c2052a7224fe1f4 21f33880f5ed949e29090ef1917c0473f66e4bd1 4540aff9c59135e33107c8cd351d19e1d13a0032 6011ce26d19a5d2c02afe4c751177e37b2b3c4c7 b6b6e6c981220e56c17f9f206733b32acac7faac
```
