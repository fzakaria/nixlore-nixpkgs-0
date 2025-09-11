From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vid-stab: unstable-2022-05-30 -> 1.1.1-unstable-2025-08-21
Date: Thu, 11 Sep 2025 16:55:43 +0000
Message-ID: <442095.patch.47b7fd149947@nixpkgs.nixlore.dev>
In-Reply-To: <442095@nixpkgs.nixlore.dev>
References: <442095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442095/commits/47b7fd149947dd2c987b1fb0194c82fffa2742d7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vid-stab/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/vid-stab/default.nix b/pkgs/development/libraries/vid-stab/default.nix
index dcc4779090b2..d1fe0035641e 100644
--- a/pkgs/development/libraries/vid-stab/default.nix
+++ b/pkgs/development/libraries/vid-stab/default.nix
@@ -6,15 +6,15 @@
   openmp,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "vid.stab";
-  version = "unstable-2022-05-30";
+  version = "1.1.1-unstable-2025-08-21";
 
   src = fetchFromGitHub {
     owner = "georgmartius";
-    repo = pname;
-    rev = "90c76aca2cb06c3ff6f7476a7cd6851b39436656";
-    sha256 = "sha256-p1VRnkBeUpET3O2FmaJMyN5/EoSOQLdmRIVbzZcQaKY=";
+    repo = "vid.stab";
+    rev = "4bd81e3cdd778e2e0edc591f14bba158ec40cfa1";
+    hash = "sha256-imSy1ywpGWbghP65NoPgUJBJmHUY5OsLWmIXk6Q1MQ4=";
   };
 
   nativeBuildInputs = [ cmake ];
