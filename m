From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] jank: add comment about LLVM 22 specification
Date: Sat, 18 Jul 2026 04:18:10 +0000
Message-ID: <543118.patch.eb82830e4685@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/eb82830e46855a4448077a560d8f3ad6b3c30b83
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More details about upstreamed changes userful to jankin LLVM 22 here: https://jank-lang.org/blog/2026-03-06-great-start/
---
 pkgs/by-name/ja/jank/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index 369fc375d20a..26821cdc322f 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  # Use LLVM 22 since it's the first LLVM version has all of jank's required changes upstreamed. Few performance regressions expected to be fixed in LLVM 23
   llvmPackages_22,
   cmake,
   ninja,
