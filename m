From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: minor updates August 2026
Date: Fri, 14 Aug 2026 21:37:30 +0000
Message-ID: <552752.c5298414139@nixpkgs.nixlore.dev>
In-Reply-To: <552752@nixpkgs.nixlore.dev>
References: <552752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552752#issuecomment-5298414139
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-552752-to-release-26.05 origin/release-26.05
cd .worktree/backport-552752-to-release-26.05
git switch --create backport-552752-to-release-26.05
git cherry-pick -x 25c7c0b6da27a6ba08db89a35d464f1ae2112f85 bc408022552ecc06f346c590c05c39193dc5324e 78007d9caa9202be84d21e1a69a18e76e9f88fe3 a248c2dd552c1259761f7efb14adc10c9302fea1 8404bf489572c1afb116b757ff1d396b2dcd2439 219d2fcdba399d68a2a528974324c5b84bed1d66
```
