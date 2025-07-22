From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.nixpkgs-check-by-name: remove throw; no need for this
Date: Tue, 22 Jul 2025 07:12:34 +0000
Message-ID: <427373.patch.e33b7b178966@nixpkgs.nixlore.dev>
In-Reply-To: <427373@nixpkgs.nixlore.dev>
References: <427373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427373/commits/e33b7b1789660ac8c48259dcc57b850bbf1074ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50f6934d89ef2a1d64b90573a5502a5cc4b33edb)
---
 pkgs/test/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index f055170a2aea..7060e9316542 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -197,8 +197,6 @@ with pkgs;
 
   buildFHSEnv = recurseIntoAttrs (callPackages ./buildFHSEnv { });
 
-  nixpkgs-check-by-name = throw "tests.nixpkgs-check-by-name is now specified in a separate repository: https://github.com/NixOS/nixpkgs-check-by-name";
-
   auto-patchelf-hook = callPackage ./auto-patchelf-hook { };
 
   # Accumulate all passthru.tests from arrayUtilities into a single attribute set.
