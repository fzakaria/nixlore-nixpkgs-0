From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_haskellPackages.*:_don=E2=80=99t_depend_on_GHC?= =?utf-8?q?=E2=80=99s_LLVM_version?=
Date: Wed, 10 Sep 2025 14:11:28 +0000
Message-ID: <441101.c3275170824@nixpkgs.nixlore.dev>
In-Reply-To: <441101@nixpkgs.nixlore.dev>
References: <441101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441101#issuecomment-3275170824
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is intentional so that there is no intermediate broken commit.

Hmm, wouldn’t it just have a useless LLVM dependency, like `haskellPackages.spaceprobe`? Or is `libraryPkgconfigDepends` special?

No big deal either way, though. This LGTM, would be happy to write a release note but also happy to let you do it.
