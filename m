From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: 0.2-unstable-2025-12-01 -> 0.2-unstable-2025-12-08
Date: Tue, 09 Dec 2025 03:29:45 +0000
Message-ID: <469164.patch.ffe24c378a5f@nixpkgs.nixlore.dev>
In-Reply-To: <469164@nixpkgs.nixlore.dev>
References: <469164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469164/commits/ffe24c378a5f8844ea9ecbdcd7e8efe5da652914
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 242170ef674d..696d58b7ad2b 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -15,14 +15,14 @@ let
 in
 ocamlPackages.buildDunePackage {
   pname = "owi";
-  version = "0.2-unstable-2025-12-01";
+  version = "0.2-unstable-2025-12-08";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "owi";
-    rev = "92403520c3ad8ea1a57d734772e2c4c22589eca3";
+    rev = "b35dafd51853b40f6b403cc5c460bed8dd2c8027";
     fetchSubmodules = true;
-    hash = "sha256-cVkHaXBeTgfHKLCIB3sTEIqu2kvYmo3gi42tRn2DcaA=";
+    hash = "sha256-qYSn47I6slnJ6brXGc5KcbR2rlSwuTyqdPyNKs1uTsQ=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
