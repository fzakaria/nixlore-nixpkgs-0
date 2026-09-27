From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/treewide: purge "utilize" in favor of "use" following styleguide
Date: Sun, 27 Sep 2026 09:08:22 +0000
Message-ID: <567384.patch.724ffde083a7@nixpkgs.nixlore.dev>
In-Reply-To: <567384@nixpkgs.nixlore.dev>
References: <567384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567384/commits/724ffde083a7a5170eee8d3b2325f0d2864dc3a1
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reapply "doc/treewide: purge utilize in favor of use according to styleguide"

This reverts commit 847e39f8f358af7f26e066b59c39e96a6f19cd9a.
---
 doc/hooks/check-phase-thread-limit-hook.section.md | 2 +-
 doc/toolchains/llvm.chapter.md                     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/hooks/check-phase-thread-limit-hook.section.md b/doc/hooks/check-phase-thread-limit-hook.section.md
index 0adc0d309c47..d1922070c98e 100644
--- a/doc/hooks/check-phase-thread-limit-hook.section.md
+++ b/doc/hooks/check-phase-thread-limit-hook.section.md
@@ -3,7 +3,7 @@
 This hook defaults a variety of environment variables known
 to control thread counts to 1. Many of these otherwise default
 to `$(nproc)`, which causes massive overloads on build machines
-if nix build jobs and build cores are already tuned to fully utilize
+if nix build jobs and build cores are already tuned to fully use
 compute capacity of a builder without additional parallelism.
 
 Currently sets the following environment variables:
diff --git a/doc/toolchains/llvm.chapter.md b/doc/toolchains/llvm.chapter.md
index 2b1df8209253..c0a5a668d936 100644
--- a/doc/toolchains/llvm.chapter.md
+++ b/doc/toolchains/llvm.chapter.md
@@ -22,7 +22,7 @@ import <nixpkgs> {
 }
 ```
 
-Note that we set `linker` to `lld`. This is because LLVM has its own linker, called "lld". By setting it, we utilize Clang and lld within this new instance of Nixpkgs. There is a shorthand method for building everything with LLVM: `pkgsLLVM`. This is easier to use with `nix-build` (or `nix build`):
+Note that we set `linker` to `lld`. This is because LLVM has its own linker, called "lld". By setting it, we use Clang and lld within this new instance of Nixpkgs. There is a shorthand method for building everything with LLVM: `pkgsLLVM`. This is easier to use with `nix-build` (or `nix build`):
 
 ```bash
 nix-build -A pkgsLLVM.hello
