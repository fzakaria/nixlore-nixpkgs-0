From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] NetworkManager VPN plug-ins: Fix critical vulnerabilities
Date: Sun, 20 Sep 2026 23:12:47 +0000
Message-ID: <565363.c5753381086@nixpkgs.nixlore.dev>
In-Reply-To: <565363@nixpkgs.nixlore.dev>
References: <565363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565363#issuecomment-5753381086
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-565363-to-release-26.05 origin/release-26.05
cd .worktree/backport-565363-to-release-26.05
git switch --create backport-565363-to-release-26.05
git cherry-pick -x 5310b2ae1f5b5eb1107b43c2d490387d2daaffa5 b4b3300c9f7df642b2f9746cff22848f8123be1e 837b83ba8be3e1de4d898a9e8ba3114115b05e2d 85b6f5ef108dc2f00d043162ff4466755a4de146 c6d4a3753f2abc8118b7a3738c54128979916b9d 8eced6a02d4119f938c3bb792b2ed9c59a494b10 e52d50d1e1001145b7c18278feb42969b8c759fe
```
