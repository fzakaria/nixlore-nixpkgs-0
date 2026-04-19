From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tigervnc: 1.16.0 -> 1.16.1
Date: Sun, 19 Apr 2026 15:48:42 +0000
Message-ID: <511470.patch.42845fbcb12b@nixpkgs.nixlore.dev>
In-Reply-To: <511470@nixpkgs.nixlore.dev>
References: <511470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511470/commits/42845fbcb12be3adf2947adbfdd2b30b70594c3c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b7b470cd0b498e2178d6874cc65c1eb914d5cf2)
---
 pkgs/by-name/ti/tigervnc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 03e6e16f2a37..2c83b525136d 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -33,14 +33,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.16.0";
+  version = "1.16.1";
   pname = "tigervnc";
 
   src = fetchFromGitHub {
     owner = "TigerVNC";
     repo = "tigervnc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aIQcFX4GQ0VniacjYherpUSgzM55Han9oMvbjMUYgfE=";
+    hash = "sha256-mK9WjnAyEqikykCa6AzB6aB+QTZtxyCBmZV+rNbLxYM=";
   };
 
   postPatch =
