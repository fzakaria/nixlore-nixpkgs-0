From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openxcom: fix build with cmake 4
Date: Wed, 08 Oct 2025 02:31:54 +0000
Message-ID: <449757.patch.89fd38cc4968@nixpkgs.nixlore.dev>
In-Reply-To: <449757@nixpkgs.nixlore.dev>
References: <449757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449757/commits/89fd38cc4968e16c50928bdf082c0b7d7a144385
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openxcom/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/openxcom/default.nix b/pkgs/games/openxcom/default.nix
index 920786ab93a4..e17ea01a0e8d 100644
--- a/pkgs/games/openxcom/default.nix
+++ b/pkgs/games/openxcom/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation {
   pname = "openxcom";
-  version = "1.0.0.2024.02.28";
+  version = "1.0.0-unstable-2025-09-28";
 
   src = fetchFromGitHub {
     owner = "OpenXcom";
     repo = "OpenXcom";
-    rev = "e2c5a1b45c33957ce7e206207c5fb752c1e79ae1";
-    hash = "sha256-2G2dSvoDdacdYsXS51h3aGLCCjbHwcvD4CNnQIH/J6A=";
+    rev = "0f262a10ff447d09571375cef6e646f70868dae2";
+    hash = "sha256-q36Lx+PRFKhL87hZr2INcjlxNUX5Y5k8YkA9WDEjagQ=";
   };
 
   nativeBuildInputs = [
