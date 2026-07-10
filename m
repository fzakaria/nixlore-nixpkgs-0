From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbd-ergol: 0-unstable-2026-07-03 -> 0-unstable-2026-07-07
Date: Fri, 10 Jul 2026 17:21:31 +0000
Message-ID: <540446.patch.05dc7586454c@nixpkgs.nixlore.dev>
In-Reply-To: <540446@nixpkgs.nixlore.dev>
References: <540446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540446/commits/05dc7586454cae6bb4a8261f3a72f9ce9dd57a3d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1032972f2c6b2801b6e04d94623546e03574a4aa)
---
 pkgs/by-name/kb/kbd-ergol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kb/kbd-ergol/package.nix b/pkgs/by-name/kb/kbd-ergol/package.nix
index f9255edd8727..7099e223b0bf 100644
--- a/pkgs/by-name/kb/kbd-ergol/package.nix
+++ b/pkgs/by-name/kb/kbd-ergol/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation {
   pname = "kbd-ergol";
-  version = "0-unstable-2026-07-03";
+  version = "0-unstable-2026-07-07";
 
   src = fetchFromCodeberg {
     owner = "Alerymin";
     repo = "kbd-ergol";
-    rev = "5111b8c90cee7daddb6c49115ba1ca665b2102ab";
-    hash = "sha256-kkxsTFNXGO8dly8r/EQyKL/JWZC4hUnq67rHChhwmkU=";
+    rev = "0af6404625fe4da03bc27e1141dc255ac49fa94e";
+    hash = "sha256-875ss78HdU03EgoSpQqLWG279Zg3tIoc6ZTP/hnedcg=";
   };
 
   strictDeps = true;
