From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_haskellPackages.*:_don=E2=80=99t_depend_on_GHC?= =?utf-8?q?=E2=80=99s_LLVM_version?=
Date: Thu, 11 Sep 2025 13:15:23 +0000
Message-ID: <441101.c3280612348@nixpkgs.nixlore.dev>
In-Reply-To: <441101@nixpkgs.nixlore.dev>
References: <441101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441101#issuecomment-3280612348
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, wouldn’t it just have a useless LLVM dependency, like `haskellPackages.spaceprobe`? Or is `libraryPkgconfigDepends` special?

I guess it was too late when I was thinking about this and I only considered the other ordering. Restored the commit.
