From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ydiff: 1.4.2 -> 1.5
Date: Tue, 09 Dec 2025 12:49:42 +0000
Message-ID: <469278.patch.3d794e148b40@nixpkgs.nixlore.dev>
In-Reply-To: <469278@nixpkgs.nixlore.dev>
References: <469278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469278/commits/3d794e148b40e2a610b773ea594ed98b06a9b135
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ydiff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ydiff/default.nix b/pkgs/development/python-modules/ydiff/default.nix
index 6f1b2ecc831d..6b0d9737f7e8 100644
--- a/pkgs/development/python-modules/ydiff/default.nix
+++ b/pkgs/development/python-modules/ydiff/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "ydiff";
-  version = "1.4.2";
+  version = "1.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ymattw";
     repo = "ydiff";
     tag = version;
-    hash = "sha256-JaGkABroj+/7MrgpFYI2vE1bndsilIodopMUnfmNhwA=";
+    hash = "sha256-9a7M6+CqGRvO1yainImN2RQVH3XMxE9PTLXJGKekXLg=";
   };
 
   patchPhase = ''
