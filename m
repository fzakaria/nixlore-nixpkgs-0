From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.customtkinter: 5.2.2 -> 6.0.0
Date: Sat, 05 Dec 2026 21:50:23 +0000
Message-ID: <598115.patch.58cfb625438f@nixpkgs.nixlore.dev>
In-Reply-To: <598115@nixpkgs.nixlore.dev>
References: <598115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598115/commits/58cfb625438fce897485c856b27137914c72ed61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/customtkinter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
index f085103a48af..4870506300a3 100644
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
