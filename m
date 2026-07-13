From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnsapi: 0-unstable-2026-07-06 -> 0-unstable-2026-07-09
Date: Mon, 13 Jul 2026 14:27:54 +0000
Message-ID: <541471.patch.d403db1d8508@nixpkgs.nixlore.dev>
In-Reply-To: <541471@nixpkgs.nixlore.dev>
References: <541471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541471/commits/d403db1d85085a12bd4db947f9c5e5813230bec5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnsapi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rn/rnsapi/package.nix b/pkgs/by-name/rn/rnsapi/package.nix
index 4d1543986eb3..2ec9227a63c3 100644
--- a/pkgs/by-name/rn/rnsapi/package.nix
+++ b/pkgs/by-name/rn/rnsapi/package.nix
@@ -7,15 +7,15 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rnsapi";
-  version = "0-unstable-2026-07-06";
+  version = "0-unstable-2026-07-09";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "attermann";
     repo = "ReticulumAPI";
-    rev = "9dc2a562c7e8695fb08c5204a403052a19af03d2";
-    hash = "sha256-8WsQyJtxkXVaObBHQCQ2VrqJUApSyePL1IVUoTE4XPk=";
+    rev = "1f20cf5d2f00894389c864d1e018d771191a9809";
+    hash = "sha256-IB67sLjOlaiAI8089ODAUNZRahvhLuiOxdGZ+4B24IE=";
   };
 
   build-system = [
@@ -48,6 +48,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/attermann/ReticulumAPI";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ drupol ];
-    mainProgram = "reticulum-api";
+    mainProgram = "rnsapid";
   };
 })
