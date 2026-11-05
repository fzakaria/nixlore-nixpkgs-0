From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgeneral: 90 -> 92
Date: Thu, 05 Nov 2026 05:55:02 +0000
Message-ID: <583481.patch.5cfad73f9346@nixpkgs.nixlore.dev>
In-Reply-To: <583481@nixpkgs.nixlore.dev>
References: <583481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583481/commits/5cfad73f93464d365ed8e9b00389f7f1025d7de9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgeneral/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgeneral/package.nix b/pkgs/by-name/li/libgeneral/package.nix
index 6c30f4921106..ac172aaa5d38 100644
--- a/pkgs/by-name/li/libgeneral/package.nix
+++ b/pkgs/by-name/li/libgeneral/package.nix
@@ -10,13 +10,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "libgeneral";
-  version = "90";
+  version = "92";
 
   src = fetchFromGitHub {
     owner = "tihmstar";
     repo = "libgeneral";
     tag = finalAttrs.version;
-    hash = "sha256-/IVh+XwUAok3RnTuQ6HuOR+GeBOAXX27xpdXWp3ISRI=";
+    hash = "sha256-H+t1AN0frc9W269XrkuJRF2U/D7+Cuph5kOZyzJARVU=";
   };
 
   # Do not depend on git to calculate version, instead
