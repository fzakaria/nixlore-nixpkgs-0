From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt-with-scala-native: 2.0.10 -> 2.0.12
Date: Wed, 28 Oct 2026 14:59:17 +0000
Message-ID: <580087.patch.eb650e86c5b7@nixpkgs.nixlore.dev>
In-Reply-To: <580087@nixpkgs.nixlore.dev>
References: <580087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580087/commits/eb650e86c5b78717ffdc35ec42053c22587cd3de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 0d3f89699171..e8e11f074ac5 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbt";
-  version = "2.0.10";
+  version = "2.0.12";
 
   src = fetchurl {
     url = "https://github.com/sbt/sbt/releases/download/v${finalAttrs.version}/sbt-${finalAttrs.version}.tgz";
-    hash = "sha256-eD/gwnhWTmf70U7KqazmuUM8+OzgrY9QrUNsskYiEFw=";
+    hash = "sha256-p5fh2UAmDJ1uigpDT/j8MkfBtxHSzzArrmKuJDKT/lU=";
   };
 
   # This is baked into conf/sbtopts below, so it is the JDK every sbt
