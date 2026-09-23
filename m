From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] warpgate: 0.26.1 -> 0.28.4
Date: Wed, 23 Sep 2026 14:46:20 +0000
Message-ID: <555116.c5796982120@nixpkgs.nixlore.dev>
In-Reply-To: <555116@nixpkgs.nixlore.dev>
References: <555116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555116#issuecomment-5796982120
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555116-to-release-26.05 origin/release-26.05
cd .worktree/backport-555116-to-release-26.05
git switch --create backport-555116-to-release-26.05
git cherry-pick -x b71518e75222f9dd8fdcef21031221543cb39371 441b7a7035c6c7ce1926de55f762290672b7a751 315434f232c300c52e49c421bf6279be01ac69e8 accca4bd9520fdd0cb1b226da953c4eb2d9fb89f 5d95c61e4e1de9f2638ca2f56d360d1ee087a4aa fdfbcde1ef0635d9231052e726013566bf63bf71 e8112eeda652937b42901d64b49f6392e1efaa83 a2cba672c94f26bad885c1227af81ef1cf5500ef ab373569a379d85eacdd404853673443b7da8f28
```
