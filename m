From: "snehasish" <snehasishcodes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/be/better-screenshots/package.nix
Date: Sat, 07 Mar 2026 18:11:39 +0000
Message-ID: <497659.patch.96bea67a6a43@nixpkgs.nixlore.dev>
In-Reply-To: <497659@nixpkgs.nixlore.dev>
References: <497659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497659/commits/96bea67a6a438413345cad7778a5013404f48002
X-GitHub-Login: snhsish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/be/better-screenshots/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/be/better-screenshots/package.nix b/pkgs/by-name/be/better-screenshots/package.nix
index 0e1637d336ff..df4408e533d0 100644
--- a/pkgs/by-name/be/better-screenshots/package.nix
+++ b/pkgs/by-name/be/better-screenshots/package.nix
@@ -16,13 +16,14 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-bms9+RuzuEh6kBV7S4yjwXWBLUSPuu0ucD/riFm07E4=";
   };
 
-  dependencies = [
-    python3Packages.setuptools
-    python3Packages.click
-    python3Packages.pillow
-    python3Packages.toml
-    python3Packages.pyyaml
-    python3Packages.requests
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    click
+    pillow
+    toml
+    pyyaml
+    requests
   ];
 
   doCheck = false;
