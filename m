From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"haskell.compiler.ghc981:_build_stage_2_?= =?utf-8?q?compiler_for_=E2=80=9Cnative_c=E2=80=A6?=
Date: Tue, 12 Aug 2025 14:17:35 +0000
Message-ID: <430983.r3110896070@nixpkgs.nixlore.dev>
In-Reply-To: <430983@nixpkgs.nixlore.dev>
References: <430983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430983#pullrequestreview-3110896070
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

IIUC, this decision in hadrian happens based on whether `--target` is passed or not.

Thus, this condition needs to match this one:

https://github.com/NixOS/nixpkgs/pull/430983/files#diff-9e48a5c084b94c4de8e97af6995749d29b21f73869a3df685a184b5a92739e80L627-L631

It does, so diff LGTM.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
