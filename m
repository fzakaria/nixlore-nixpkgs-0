From: =?utf-8?q?Magnus_Gro=C3=9F?= <magnus@mggross.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] durden: 0-unstable-2024-06-23 -> 0.6.3
Date: Sat, 27 Dec 2025 10:52:38 +0000
Message-ID: <474538.patch.a8d0b9fc874a@nixpkgs.nixlore.dev>
In-Reply-To: <474538@nixpkgs.nixlore.dev>
References: <474538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474538/commits/a8d0b9fc874a0270b43d2ee3e342b1a7e3774b7a
X-GitHub-Login: vimpostor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/durden/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/durden/package.nix b/pkgs/by-name/du/durden/package.nix
index ddade15821a1..add016690ff1 100644
--- a/pkgs/by-name/du/durden/package.nix
+++ b/pkgs/by-name/du/durden/package.nix
@@ -1,18 +1,19 @@
 {
   lib,
   stdenvNoCC,
-  fetchFromGitHub,
+  fetchFromGitea,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "durden";
-  version = "0-unstable-2024-06-23";
+  version = "0.6.3";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "letoram";
     repo = "durden";
-    rev = "dffb94b69355ffa9cda074c1d0a48af74b78c220";
-    hash = "sha256-sBhlBk4vAYwedw4VerUfY80SXbVoEDid54si6qwDeXs=";
+    tag = finalAttrs.version;
+    hash = "sha256-dWLOLOICcVjqYTw8KAPM2/xgB9mTSEdGGIHD1WSrIvA=";
   };
 
   dontConfigure = true;
