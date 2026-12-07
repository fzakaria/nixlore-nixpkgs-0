From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everest: 6696 -> 6722
Date: Mon, 07 Dec 2026 19:12:17 +0000
Message-ID: <598890.patch.d7a0b99b04fc@nixpkgs.nixlore.dev>
In-Reply-To: <598890@nixpkgs.nixlore.dev>
References: <598890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598890/commits/d7a0b99b04fc48f21d69f57ea1f97304dcc3d3ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everest-bin/package.nix | 6 +++---
 pkgs/by-name/ev/everest/package.nix     | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ev/everest-bin/package.nix b/pkgs/by-name/ev/everest-bin/package.nix
index 70b4cbd3cca1..9d5da1e170d1 100644
--- a/pkgs/by-name/ev/everest-bin/package.nix
+++ b/pkgs/by-name/ev/everest-bin/package.nix
@@ -8,15 +8,15 @@
 
 let
   pname = "everest";
-  version = "6696";
+  version = "6722";
   phome = "$out/lib/Celeste";
 in
 stdenvNoCC.mkDerivation {
   inherit pname version;
   src = fetchzip {
-    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6696.0/main.zip";
+    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6722.0/main.zip";
     extension = "zip";
-    hash = "sha256-b5YXIrAgXNmFI3A4N27H4xHOpjLQEBQzhneNXl/vz20=";
+    hash = "sha256-YsIVOy9GJFpuvnM89seO207XmFGH0W32V6ew+ypbgUM=";
   };
   buildInputs = [
     icu
diff --git a/pkgs/by-name/ev/everest/package.nix b/pkgs/by-name/ev/everest/package.nix
index cff31bcd6e50..bc0de14e2001 100644
--- a/pkgs/by-name/ev/everest/package.nix
+++ b/pkgs/by-name/ev/everest/package.nix
@@ -11,8 +11,8 @@
 
 let
   pname = "everest";
-  version = "6696";
-  rev = "254c5d911485fe3187bd2051f0d74e6512512ee6";
+  version = "6722";
+  rev = "667adf2d4b76a52beb7d8b20df1a226f22532b35";
   phome = "$out/lib/Celeste";
 in
 buildDotnetModule {
@@ -25,7 +25,7 @@ buildDotnetModule {
     fetchSubmodules = true;
     # TODO: use leaveDotGit = true and modify external/MonoMod in postFetch to please SourceLink
     # Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty.
-    hash = "sha256-zELowmDTDMT2G22U85B+p31XX3UagP5mvMOIWr6w2tU=";
+    hash = "sha256-4W/JGTpQ3SX615rCYs2RDhu/wNtMWafbNM3T9AdZ1MA=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook ];
