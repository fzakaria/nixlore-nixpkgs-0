From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"haskell.compiler.ghc981:_build_stage_2_?= =?utf-8?q?compiler_for_=E2=80=9Cnative_c=E2=80=A6?=
Date: Tue, 12 Aug 2025 17:34:18 +0000
Message-ID: <430983.c3180334472@nixpkgs.nixlore.dev>
In-Reply-To: <430983@nixpkgs.nixlore.dev>
References: <430983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430983#issuecomment-3180334472
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well `CrossCompiling` textually compares `target` and `host` which may actually be the same even when `targetPlatform != hostPlatform`, but that's a battle for another day.
