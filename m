From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt-with-scala-native: 2.1.0 -> 2.1.2
Date: Tue, 01 Dec 2026 22:32:56 +0000
Message-ID: <596313.patch.e95a8beff54e@nixpkgs.nixlore.dev>
In-Reply-To: <596313@nixpkgs.nixlore.dev>
References: <596313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596313/commits/e95a8beff54efa2dfb923930af9e5e2dfc8c2daf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 8327e3765f0c..809d4950b88e 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbt";
-  version = "2.1.0";
+  version = "2.1.2";
 
   src = fetchurl {
     url = "https://github.com/sbt/sbt/releases/download/v${finalAttrs.version}/sbt-${finalAttrs.version}.tgz";
-    hash = "sha256-wm2jRDP/qKUDaCzJt9N4nthDBQcLnxh5SPCkG4LXbxA=";
+    hash = "sha256-5uZH0EyDCFBwgJk7D0G+1+ailko/w0gv7rUlFJMKjGQ=";
   };
 
   # This is baked into conf/sbtopts below, so it is the JDK every sbt
