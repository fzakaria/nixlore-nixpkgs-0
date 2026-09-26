From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nicotine-plus: 3.3.10 -> 3.3.11
Date: Sat, 26 Sep 2026 05:23:57 +0000
Message-ID: <567064.patch.d5bd46fb86e3@nixpkgs.nixlore.dev>
In-Reply-To: <567064@nixpkgs.nixlore.dev>
References: <567064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567064/commits/d5bd46fb86e3516da9fb5b536e844c3821608ce6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nicotine-plus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nicotine-plus/package.nix b/pkgs/by-name/ni/nicotine-plus/package.nix
index 85748cd40eb8..8a6501f7f0f0 100644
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
