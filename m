From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] durden: 0-unstable-2024-06-23 -> 0-unstable-2025-08-22
Date: Sat, 23 Aug 2025 18:59:18 +0000
Message-ID: <436263.patch.42c4b8b368cd@nixpkgs.nixlore.dev>
In-Reply-To: <436263@nixpkgs.nixlore.dev>
References: <436263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436263/commits/42c4b8b368cdb701d8ace19049751f97702f9e8c
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/durden/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/du/durden/package.nix b/pkgs/by-name/du/durden/package.nix
index ec2551d8edf3..bd2ac5c6a43d 100644
--- a/pkgs/by-name/du/durden/package.nix
+++ b/pkgs/by-name/du/durden/package.nix
@@ -1,18 +1,17 @@
 {
   lib,
   stdenvNoCC,
-  fetchFromGitHub,
+  fetchfossil,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "durden";
-  version = "0-unstable-2024-06-23";
+  version = "0-unstable-2025-08-22";
 
-  src = fetchFromGitHub {
-    owner = "letoram";
-    repo = "durden";
-    rev = "dffb94b69355ffa9cda074c1d0a48af74b78c220";
-    hash = "sha256-sBhlBk4vAYwedw4VerUfY80SXbVoEDid54si6qwDeXs=";
+  src = fetchfossil {
+    url = "https://chiselapp.com/user/letoram/repository/durden";
+    rev = "b880edb269c99ece8ae6dd5713d459036676359d8fe6c3626acaf87aa56e4793";
+    hash = "sha256-GwYMgw8NjnoJcXs35UUW8cTI6Zfies+5Q6i+NHIHYPQ=";
   };
 
   dontConfigure = true;
