From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tigervnc: 1.16.0 -> 1.16.1
Date: Wed, 25 Mar 2026 00:54:00 +0000
Message-ID: <503205.patch.0b7b470cd0b4@nixpkgs.nixlore.dev>
In-Reply-To: <503205@nixpkgs.nixlore.dev>
References: <503205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503205/commits/0b7b470cd0b498e2178d6874cc65c1eb914d5cf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigervnc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 88b6226f9eff..adb370bf4e65 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -52,14 +52,14 @@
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
