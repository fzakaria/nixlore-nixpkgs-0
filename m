From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everest: 6662 -> 6696
Date: Mon, 16 Nov 2026 08:55:46 +0000
Message-ID: <588934.patch.857272f234a1@nixpkgs.nixlore.dev>
In-Reply-To: <588934@nixpkgs.nixlore.dev>
References: <588934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588934/commits/857272f234a192daa87ee302759e5729e4cd6f97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everest-bin/package.nix | 6 +++---
 pkgs/by-name/ev/everest/package.nix     | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ev/everest-bin/package.nix b/pkgs/by-name/ev/everest-bin/package.nix
index fced5b17fec2..70b4cbd3cca1 100644
--- a/pkgs/by-name/ev/everest-bin/package.nix
+++ b/pkgs/by-name/ev/everest-bin/package.nix
@@ -8,15 +8,15 @@
 
 let
   pname = "everest";
-  version = "6662";
+  version = "6696";
   phome = "$out/lib/Celeste";
 in
 stdenvNoCC.mkDerivation {
   inherit pname version;
   src = fetchzip {
-    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6662.0/main.zip";
+    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6696.0/main.zip";
     extension = "zip";
-    hash = "sha256-5a0vNO1gGU/kWTb7OWxZzJsOawwIwKRHx/QiT5jp3ys=";
+    hash = "sha256-b5YXIrAgXNmFI3A4N27H4xHOpjLQEBQzhneNXl/vz20=";
   };
   buildInputs = [
     icu
diff --git a/pkgs/by-name/ev/everest/package.nix b/pkgs/by-name/ev/everest/package.nix
index db497a5d3e64..cff31bcd6e50 100644
--- a/pkgs/by-name/ev/everest/package.nix
+++ b/pkgs/by-name/ev/everest/package.nix
@@ -11,8 +11,8 @@
 
 let
   pname = "everest";
-  version = "6662";
-  rev = "322fb9e19d890564b997657fe362d8d44b1f338d";
+  version = "6696";
+  rev = "254c5d911485fe3187bd2051f0d74e6512512ee6";
   phome = "$out/lib/Celeste";
 in
 buildDotnetModule {
@@ -25,7 +25,7 @@ buildDotnetModule {
     fetchSubmodules = true;
     # TODO: use leaveDotGit = true and modify external/MonoMod in postFetch to please SourceLink
     # Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty.
-    hash = "sha256-GgHZdSKL2evfMJztOn144nlYpZ59Y3tdEqzlSB48Ebw=";
+    hash = "sha256-zELowmDTDMT2G22U85B+p31XX3UagP5mvMOIWr6w2tU=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook ];
