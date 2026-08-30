From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everest: 6458 -> 6485
Date: Sun, 30 Aug 2026 14:01:37 +0000
Message-ID: <558046.patch.c4436bfa80cf@nixpkgs.nixlore.dev>
In-Reply-To: <558046@nixpkgs.nixlore.dev>
References: <558046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558046/commits/c4436bfa80cf9334bf7ba19ff79170181d5dee6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everest-bin/package.nix | 6 +++---
 pkgs/by-name/ev/everest/package.nix     | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ev/everest-bin/package.nix b/pkgs/by-name/ev/everest-bin/package.nix
index 959dcb2be9ce..abfafdb53ca9 100644
--- a/pkgs/by-name/ev/everest-bin/package.nix
+++ b/pkgs/by-name/ev/everest-bin/package.nix
@@ -8,15 +8,15 @@
 
 let
   pname = "everest";
-  version = "6458";
+  version = "6485";
   phome = "$out/lib/Celeste";
 in
 stdenvNoCC.mkDerivation {
   inherit pname version;
   src = fetchzip {
-    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6458.0/main.zip";
+    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6485.0/main.zip";
     extension = "zip";
-    hash = "sha256-5PQ2oC7dm7vyIwN2oFyGyRa+H7rRokNVzky6RXZAn94=";
+    hash = "sha256-x0YHGI9x7YFMwPUJ4W2oUdDyWYLDC/+OkQg3G+zel9A=";
   };
   buildInputs = [
     icu
diff --git a/pkgs/by-name/ev/everest/package.nix b/pkgs/by-name/ev/everest/package.nix
index 3b144607d283..3db9e5c988e5 100644
--- a/pkgs/by-name/ev/everest/package.nix
+++ b/pkgs/by-name/ev/everest/package.nix
@@ -11,8 +11,8 @@
 
 let
   pname = "everest";
-  version = "6458";
-  rev = "4bbde91b8dbaaddef2ceec75ca0cd6d59b3b8d00";
+  version = "6485";
+  rev = "64efa06727ee79919172f88d52525ebf120ccf04";
   phome = "$out/lib/Celeste";
 in
 buildDotnetModule {
@@ -25,7 +25,7 @@ buildDotnetModule {
     fetchSubmodules = true;
     # TODO: use leaveDotGit = true and modify external/MonoMod in postFetch to please SourceLink
     # Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty.
-    hash = "sha256-8OVfI6kRmpFVZEf1kHL7pB9lXb2Zt8Wbr9+B2IQbDZM=";
+    hash = "sha256-4BtXcZd+KhDGB7pC+W0kiPk++s0RqsacNvZjnbdgxNc=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook ];
