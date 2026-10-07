From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] osu-lazer: 2026.920.0 -> 2026.921.0
Date: Wed, 07 Oct 2026 23:33:20 +0000
Message-ID: <571538.patch.166055220979@nixpkgs.nixlore.dev>
In-Reply-To: <571538@nixpkgs.nixlore.dev>
References: <571538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571538/commits/1660552209799f6498f9aaf9e396f1cf9d9c2da0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f583d7815ae770a6f24786e3ac92f0a1a0d6bf5)
---
 pkgs/by-name/os/osu-lazer/deps.json   | 8 ++++----
 pkgs/by-name/os/osu-lazer/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer/deps.json b/pkgs/by-name/os/osu-lazer/deps.json
index 776319889898..73594cc4fba2 100644
--- a/pkgs/by-name/os/osu-lazer/deps.json
+++ b/pkgs/by-name/os/osu-lazer/deps.json
@@ -581,8 +581,8 @@
   },
   {
     "pname": "ppy.osu.Framework",
-    "version": "2026.918.0",
-    "hash": "sha256-+87AJ1VGLx/HsINqED/laAK1dAWCtmTONJcrCksFa4c="
+    "version": "2026.921.0",
+    "hash": "sha256-0Ft3vUaE8LIerpC6AFOhFKHXzdNZ9doIV7bVinHUuTg="
   },
   {
     "pname": "ppy.osu.Framework.NativeLibs",
@@ -631,8 +631,8 @@
   },
   {
     "pname": "ppy.Veldrid.SPIRV",
-    "version": "1.0.15-g85a0a20a7c",
-    "hash": "sha256-jMR04k7YZvHHiHEzUJUjcS5s+8d9Vim4I058lM4aaK4="
+    "version": "1.0.15-g5911265ec3",
+    "hash": "sha256-XiA2gCiQzjsErPOF4TrbQBhnahFXHIVlsetlEOpPTeI="
   },
   {
     "pname": "ppy.Vk",
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index d4927bb6dbf7..322207adfadc 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -23,13 +23,13 @@
 
 buildDotnetModule rec {
   pname = "osu-lazer";
-  version = "2026.920.0";
+  version = "2026.921.0";
 
   src = fetchFromGitHub {
     owner = "ppy";
     repo = "osu";
     tag = "${version}-lazer";
-    hash = "sha256-VTyOULd0pdbepCNKnVPehBnYl+Wd13IO1y9lzNA8x3s=";
+    hash = "sha256-/1h23G6ag9VuApG4TXocozWiT+F7bG5WE0m1E7XLoT0=";
   };
 
   projectFile = "osu.Desktop/osu.Desktop.csproj";
