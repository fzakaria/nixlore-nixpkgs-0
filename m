From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Cosmic stable 1.4.0
Date: Mon, 27 Jul 2026 01:56:29 +0000
Message-ID: <544750.c5086534704@nixpkgs.nixlore.dev>
In-Reply-To: <544750@nixpkgs.nixlore.dev>
References: <544750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544750#issuecomment-5086534704
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544750-to-release-26.05 origin/release-26.05
cd .worktree/backport-544750-to-release-26.05
git switch --create backport-544750-to-release-26.05
git cherry-pick -x 3952c665dd7cecb1597434df99a90aef99e43423 2533589fc07984f3f11eb72e1e8c26ebce512692 d6022a7c7990a60fbfe8d96f1aa0ee3d2d2ae224 5c8e5339de3fb3b229745deb4b0bea4c9a6f0108 f186317577402ca2b0ebbd03e0a04f1607fcdd80 4db2b1cd4002dc44aca8c504de86f48d1ecf65fe c080bd575f3598857cd0f393292f82a61bfa2127 17feb39f273536143656ddbace83c72749aa8c4e b5c1bac578585a9c2d5ab11af18fdd07181ee692 b9b010e26d25e770df9e645d622fdd29e1527fbb ad3d6eb377e3d793de52886580818442713d543f 1fa4dc0333ed6f6e093c820f5661f7889ddcff43 c273429199091ccc206b27b8624cb977d9b7740b 7f70abc3298841ecf9617153a2270792d686e7fe cc5bcdb6fd141ed36d48a257c5771a6202572ffe a77a76e82699f955d77418a9619a6ea34d025ac3 bbb64152ed225665d885d950086e8c0836b1583a 6dc364ec76a05a7958c647b3df26ea5eda350d06 46cf6111a5496738ff291c556fa4b76cae847c36 9b85349245d432188821f23362cca18f5f6f4e22 b60fa532fc724a2fd57901a029d5d64ce6fafeca c42d788577bcc4e70417d19ae44478747c76d3ce ec025949bb41f357af13b8eaf318256fdc160f2a 36cefa3e47c3de95d58095c4a33ba1b266d9cf66 6579ee3f7fe900b0176cc59359a7d7e2dca36aa7 d6f27e05007bb0b7625fed6e83a49d0f126a5608 cd1d5a98b603498fe87ff28da06f04cdc5c9146e cd8b0289be628b1f6330f7dcca7355866a27d78e
```
