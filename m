From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nemo-relay: 0.11.1 -> 0.11.2
Date: Mon, 23 Nov 2026 10:29:40 +0000
Message-ID: <592058.patch.0a7064cef8d4@nixpkgs.nixlore.dev>
In-Reply-To: <592058@nixpkgs.nixlore.dev>
References: <592058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592058/commits/0a7064cef8d4ac98b1ff36222ebe40d59be80279
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nemo-relay/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
index abf278847817..413567dba678 100644
--- a/pkgs/development/python-modules/nemo-relay/default.nix
+++ b/pkgs/development/python-modules/nemo-relay/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nemo-relay";
-  version = "0.11.1";
+  version = "0.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nemo-relay";
     tag = finalAttrs.version;
-    hash = "sha256-BwoeCwHbvVNtx4fkR1uIRh95T63UBMbvrJtiE6+/BWY=";
+    hash = "sha256-xP4MTwHVpks4ItKucIvF1ChWdlCOmTZ6kHg489efuoo=";
   };
 
   postPatch = ''
@@ -58,7 +58,7 @@ buildPythonPackage (finalAttrs: {
       version
       src
       ;
-    hash = "sha256-xjImAQmLLOzSuO0LMRnoIZ5SoYMv7WBFSkJxgL+AOX4=";
+    hash = "sha256-ng5UYXMXHVA3jG9PRk2L4W9FVM6XAcHoOyeWkMS702I=";
   };
 
   nativeBuildInputs = [
