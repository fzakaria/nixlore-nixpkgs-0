From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.packages.integer-simple: remove unused includes
Date: Fri, 05 Sep 2025 10:18:45 +0000
Message-ID: <440383.patch.c16cbd428239@nixpkgs.nixlore.dev>
In-Reply-To: <440383@nixpkgs.nixlore.dev>
References: <440383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440383/commits/c16cbd4282396f9afd3f748f96537e8a7f804f82
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These versions were dropped from Nixpkgs already.

(cherry picked from commit 2f336e2a073df0f60e56f68b49f0301de8683975)
---
 pkgs/top-level/haskell-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 2b33b1c74163..4434bc6dccfc 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -10,8 +10,6 @@
 let
   # These are attributes in compiler that support integer-simple.
   integerSimpleIncludes = [
-    "ghc88"
-    "ghc884"
     "ghc810"
     "ghc8107"
   ];
