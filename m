From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moonraker-api: 2.0.6 -> 4.0.0
Date: Fri, 12 Jun 2026 16:03:34 +0000
Message-ID: <531070.patch.d88d51df8f53@nixpkgs.nixlore.dev>
In-Reply-To: <531070@nixpkgs.nixlore.dev>
References: <531070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531070/commits/d88d51df8f53a6119d03ae6c2f73845a852eb1f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moonraker-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moonraker-api/default.nix b/pkgs/development/python-modules/moonraker-api/default.nix
index d20598fce033..371c20794e14 100644
--- a/pkgs/development/python-modules/moonraker-api/default.nix
+++ b/pkgs/development/python-modules/moonraker-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "moonraker-api";
-  version = "2.0.6";
+  version = "4.0.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "cmroche";
     repo = "moonraker-api";
     tag = "v${version}";
-    hash = "sha256-AwSHF9BbxKBXIQdG4OX1vYYP/ST4jSz3uMMDUx0MSEg=";
+    hash = "sha256-I+/c3dVVuNGKWztVsEKi2AErACbhQoU8ZE3ye9B2HxM=";
   };
 
   postPatch = ''
