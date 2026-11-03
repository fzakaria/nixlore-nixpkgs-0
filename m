From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitvis-protobuf: 2.0.4 -> 2.0.5
Date: Tue, 03 Nov 2026 09:44:42 +0000
Message-ID: <582609.patch.5893848cbdad@nixpkgs.nixlore.dev>
In-Reply-To: <582609@nixpkgs.nixlore.dev>
References: <582609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582609/commits/5893848cbdad90d9e420439a4704be1ad474c146
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitvis-protobuf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitvis-protobuf/default.nix b/pkgs/development/python-modules/bitvis-protobuf/default.nix
index e1ee6b55e9d3..79e8674a7632 100644
--- a/pkgs/development/python-modules/bitvis-protobuf/default.nix
+++ b/pkgs/development/python-modules/bitvis-protobuf/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bitvis-protobuf";
-  version = "2.0.4";
+  version = "2.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bitvis-io";
     repo = "bitvis-protobuf";
     tag = finalAttrs.version;
-    hash = "sha256-WLbWm37VsyTJ2wba8K5dGnILsmp31Kd7OFgK0ScwhRA=";
+    hash = "sha256-kwlohD4QsWYUE3mX3V3kneGRv3vA3HaS2dCGfOftmEI=";
   };
 
   postPatch = ''
