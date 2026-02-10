From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Tue, 10 Feb 2026 13:23:02 +0000
Message-ID: <485380.rc2787938624@nixpkgs.nixlore.dev>
In-Reply-To: <485380.patch.20a48f24b407@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev> <485380.patch.20a48f24b407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#discussion_r2787938624
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/patches/llbuild-fix-missing-cstdint.patch b/pkgs/development/compilers/swift/swiftpm/patches/llbuild-fix-missing-cstdint.patch

This is vendored from an old version of https://github.com/llvm/llvm-test-suite/blob/main/MicroBenchmarks/libs/benchmark/googletest/googletest/src/gtest-death-test.cc, and it's not clear if it'll still be a problem after they update.
