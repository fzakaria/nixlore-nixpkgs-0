From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everest: 6485 -> 6531
Date: Thu, 10 Sep 2026 04:41:11 +0000
Message-ID: <561809.patch.f8c829b365ab@nixpkgs.nixlore.dev>
In-Reply-To: <561809@nixpkgs.nixlore.dev>
References: <561809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561809/commits/f8c829b365abe16f3e93de257b1d6c15a43bfbf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everest-bin/package.nix | 6 +++---
 pkgs/by-name/ev/everest/package.nix     | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ev/everest-bin/package.nix b/pkgs/by-name/ev/everest-bin/package.nix
index abfafdb53ca9..1bc5b34cfd15 100644
--- a/pkgs/by-name/ev/everest-bin/package.nix
+++ b/pkgs/by-name/ev/everest-bin/package.nix
@@ -8,15 +8,15 @@
 
 let
   pname = "everest";
-  version = "6485";
+  version = "6531";
   phome = "$out/lib/Celeste";
 in
 stdenvNoCC.mkDerivation {
   inherit pname version;
   src = fetchzip {
-    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6485.0/main.zip";
+    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6531.0/main.zip";
     extension = "zip";
-    hash = "sha256-x0YHGI9x7YFMwPUJ4W2oUdDyWYLDC/+OkQg3G+zel9A=";
+    hash = "sha256-nw/JowaUKxdPLtmnbiYEs1tWdsH1PsefrY70M+gGAvQ=";
   };
   buildInputs = [
     icu
diff --git a/pkgs/by-name/ev/everest/package.nix b/pkgs/by-name/ev/everest/package.nix
index 3db9e5c988e5..858adaef7bc5 100644
--- a/pkgs/by-name/ev/everest/package.nix
+++ b/pkgs/by-name/ev/everest/package.nix
@@ -11,8 +11,8 @@
 
 let
   pname = "everest";
-  version = "6485";
-  rev = "64efa06727ee79919172f88d52525ebf120ccf04";
+  version = "6531";
+  rev = "d72e94f4b9e62b91cbdea674587ed39d53de9550";
   phome = "$out/lib/Celeste";
 in
 buildDotnetModule {
@@ -25,7 +25,7 @@ buildDotnetModule {
     fetchSubmodules = true;
     # TODO: use leaveDotGit = true and modify external/MonoMod in postFetch to please SourceLink
     # Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty.
-    hash = "sha256-4BtXcZd+KhDGB7pC+W0kiPk++s0RqsacNvZjnbdgxNc=";
+    hash = "sha256-F7FTCJqVqvqS+OPPK2K03ZUixqU5p55d3SURYMHXUpk=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook ];
