From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nicotine-plus: 3.3.10 -> 3.3.11
Date: Tue, 27 Oct 2026 22:29:09 +0000
Message-ID: <579821.patch.2fbac13768b0@nixpkgs.nixlore.dev>
In-Reply-To: <579821@nixpkgs.nixlore.dev>
References: <579821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579821/commits/2fbac13768b09ebbccd1e352a519835ce560d7c5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5bd46fb86e3516da9fb5b536e844c3821608ce6)
---
 pkgs/by-name/ni/nicotine-plus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nicotine-plus/package.nix b/pkgs/by-name/ni/nicotine-plus/package.nix
index 0537bf623b92..2aef5ecb1c7f 100644
--- a/pkgs/by-name/ni/nicotine-plus/package.nix
+++ b/pkgs/by-name/ni/nicotine-plus/package.nix
@@ -13,7 +13,7 @@
 let
 
   pname = "nicotine-plus";
-  version = "3.3.10";
+  version = "3.3.11";
 in
 python3Packages.buildPythonApplication {
   inherit pname version;
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication {
     owner = "nicotine-plus";
     repo = "nicotine-plus";
     tag = version;
-    hash = "sha256-ic/+Us56UewMjD8vgmxxCisoId96Qtaq8/Ll+CCFR3Y=";
+    hash = "sha256-/+sk5Ur/nfgIFbnCgXtgjNevt3NMbVcgoQni/oD5owo=";
   };
 
   nativeBuildInputs = [
