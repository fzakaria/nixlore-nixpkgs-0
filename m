From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ettercap: 0.8.4-unstable-2025-07-16 -> 0.8.5.1
Date: Wed, 11 Nov 2026 08:39:55 +0000
Message-ID: <586617.patch.d3c5d0018b27@nixpkgs.nixlore.dev>
In-Reply-To: <586617@nixpkgs.nixlore.dev>
References: <586617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586617/commits/d3c5d0018b272a70c60d6de8dd6150743e22231e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-125400 .. CVE-2026-125406 and a heap buffer overflow
in the GG dissector.

Changelog: https://github.com/Ettercap/ettercap/blob/v0.8.5.1/CHANGELOG
(cherry picked from commit 0ab60a9b94579ce951b5edde97af791237467bcb)
---
 pkgs/by-name/et/ettercap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
index a34721462648..96830948d44e 100644
--- a/pkgs/by-name/et/ettercap/package.nix
+++ b/pkgs/by-name/et/ettercap/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ettercap";
-  version = "0.8.4-unstable-2025-07-16";
+  version = "0.8.5.1";
 
   src = fetchFromGitHub {
     owner = "Ettercap";
     repo = "ettercap";
-    rev = "26ef2d2e1432b866460f9c4ddf9e4dce3db1a5ab";
-    hash = "sha256-T3LsOD2LGbk4f5un3l5Ybf5/kgYQJfw7lGa2UXB/brY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HTHrQTHs3WKQXbfFbtVixACwEaiiYIivdqgaFHKIB3M=";
   };
 
   strictDeps = true;
