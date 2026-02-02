From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2026-01-22 -> 0.4.0-unstable-2026-02-01
Date: Mon, 02 Feb 2026 09:24:50 +0000
Message-ID: <486208.patch.d1c0c99daa29@nixpkgs.nixlore.dev>
In-Reply-To: <486208@nixpkgs.nixlore.dev>
References: <486208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486208/commits/d1c0c99daa29988f739ee923cb8ae037eca16e9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 9e78eb855790..790f1d26a92d 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2026-01-22";
+  version = "0.4.0-unstable-2026-02-01";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "77a0299172e271fe62393f870d61f2033f201ca2";
-    hash = "sha256-4V7nFW4KhfxOFvjQllcE6YHNuUDiYDFvBrlZk5r5tUQ=";
+    rev = "52a3a4be4035fac1bec56ee6f20ae50ea15f8c31";
+    hash = "sha256-HrLOo9duWDOxoranH2fo9KVs3OIV0oHDvzEcWdwthTs=";
   };
 
   nativeBuildInputs = [
