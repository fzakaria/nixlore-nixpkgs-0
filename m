From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.customtkinter: 5.2.2 -> 6.0.0
Date: Thu, 22 Jan 2026 09:06:55 +0000
Message-ID: <482624.patch.5f7acb3046d7@nixpkgs.nixlore.dev>
In-Reply-To: <482624@nixpkgs.nixlore.dev>
References: <482624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482624/commits/5f7acb3046d78fc0cc9c68248f1c975d3511e2b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/customtkinter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
index 18bfb637d410..5b78dc39232c 100644
--- a/pkgs/development/python-modules/customtkinter/default.nix
+++ b/pkgs/development/python-modules/customtkinter/default.nix
@@ -10,7 +10,7 @@
 }:
 let
   pname = "customtkinter";
-  version = "5.2.2";
+  version = "6.0.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -20,7 +20,7 @@ buildPythonPackage {
     owner = "TomSchimansky";
     repo = "CustomTkinter";
     tag = "v${version}";
-    hash = "sha256-1g2wdXbUv5xNnpflFLXvU39s16kmwvuegKWd91E3qm4=";
+    hash = "sha256-rRkqyyWxWmJqXS9dT/T5K99+AGY6xDjtrKLRG/Yo7tc=";
   };
 
   build-system = [
