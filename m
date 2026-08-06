From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.uosc: 5.12.0 -> 5.13.0
Date: Thu, 06 Aug 2026 14:11:43 +0000
Message-ID: <549890.patch.3316d03606ea@nixpkgs.nixlore.dev>
In-Reply-To: <549890@nixpkgs.nixlore.dev>
References: <549890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549890/commits/3316d03606ea76aca3f0ae6e45ed8213258b9874
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tomasklaen/uosc/compare/5.12.0...5.13.0
---
 pkgs/by-name/mp/mpv/scripts/uosc.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/uosc.nix b/pkgs/by-name/mp/mpv/scripts/uosc.nix
index 7ac6405d2147..36cfa3de6769 100644
--- a/pkgs/by-name/mp/mpv/scripts/uosc.nix
+++ b/pkgs/by-name/mp/mpv/scripts/uosc.nix
@@ -9,14 +9,14 @@
 
 buildLua (finalAttrs: {
   pname = "uosc";
-  version = "5.12.0";
+  version = "5.13.0";
   scriptPath = "src/uosc";
 
   src = fetchFromGitHub {
     owner = "tomasklaen";
     repo = "uosc";
     rev = finalAttrs.version;
-    hash = "sha256-vSs6X++WIM9NfTvcsJgwiKmTuU0eu3i3cffsdCVSyV4=";
+    hash = "sha256-5fHihGI2rodEByqTRs3NasmLUBjG3VY9l/YnKDCKSt8=";
   };
   passthru.updateScript = gitUpdater { };
 
