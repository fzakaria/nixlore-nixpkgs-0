From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperrogue: 13.1i -> 13.1o
Date: Sat, 09 May 2026 23:38:27 +0000
Message-ID: <518526.patch.17545db5d0d5@nixpkgs.nixlore.dev>
In-Reply-To: <518526@nixpkgs.nixlore.dev>
References: <518526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518526/commits/17545db5d0d5af2e07480bf70d3187c5f1899ae0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperrogue/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyperrogue/package.nix b/pkgs/by-name/hy/hyperrogue/package.nix
index 22358bf1783c..8d399cbccd66 100644
--- a/pkgs/by-name/hy/hyperrogue/package.nix
+++ b/pkgs/by-name/hy/hyperrogue/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyperrogue";
-  version = "13.1i";
+  version = "13.1o";
 
   src = fetchFromGitHub {
     owner = "zenorogue";
     repo = "hyperrogue";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-JFSPbcbPuTKq9TNMCwpjDOEaI3SdAfcnSIi/uZkYT7w=";
+    sha256 = "sha256-kbkUUpx4gcHUuT/pg0d2zfNnT9TOlmdhcOD36LE2U7s=";
   };
 
   env = {
