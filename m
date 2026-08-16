From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.ghidraninja-ghidra-scripts: fix version, use hash
Date: Sun, 16 Aug 2026 00:40:23 +0000
Message-ID: <553164.patch.8f72b8d1f9db@nixpkgs.nixlore.dev>
In-Reply-To: <553164@nixpkgs.nixlore.dev>
References: <553164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553164/commits/8f72b8d1f9dbbf7a5ae382ce420d732ba8a06025
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ghidra/extensions/ghidraninja-ghidra-scripts/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix b/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix
index 47b961603e01..cdbf47c3c0d4 100644
--- a/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix
+++ b/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix
@@ -10,13 +10,13 @@
 
 buildGhidraScripts {
   pname = "ghidraninja-ghidra-scripts";
-  version = "unstable-2020-10-07";
+  version = "0-unstable-2020-10-08";
 
   src = fetchFromGitHub {
     owner = "ghidraninja";
     repo = "ghidra_scripts";
     rev = "99f2a8644a29479618f51e2d4e28f10ba5e9ac48";
-    sha256 = "aElx0mp66/OHQRfXwTkqdLL0gT2T/yL00bOobYleME8=";
+    hash = "sha256-aElx0mp66/OHQRfXwTkqdLL0gT2T/yL00bOobYleME8=";
   };
 
   postPatch = ''
