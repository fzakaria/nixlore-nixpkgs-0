From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blesh: 0.4.0-devel3-unstable-2026-05-28 -> 0.4.0-devel3-unstable-2026-06-21
Date: Wed, 24 Jun 2026 16:27:14 +0000
Message-ID: <535001.patch.cb1b4bc0b5cb@nixpkgs.nixlore.dev>
In-Reply-To: <535001@nixpkgs.nixlore.dev>
References: <535001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535001/commits/cb1b4bc0b5cb27cfa9a1cf6adb4eefcb73efe9d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blesh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
index a1a7de4a50a3..c9e3b727dbf4 100644
--- a/pkgs/by-name/bl/blesh/package.nix
+++ b/pkgs/by-name/bl/blesh/package.nix
@@ -10,14 +10,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "blesh";
-  version = "0.4.0-devel3-unstable-2026-05-28";
+  version = "0.4.0-devel3-unstable-2026-06-21";
 
   src = fetchFromGitHub {
     owner = "akinomyoga";
     repo = "ble.sh";
-    rev = "f38850cb0add16f110341a517ff7c849adb43e57";
+    rev = "6cffa910eccce252fa391875c7c03c94fb6f1b09";
     fetchSubmodules = true;
-    hash = "sha256-EtOCZvUkzstXaT7N9qe+oT7+7ExlREsobzY+ylNy/7Y=";
+    hash = "sha256-CUIHfK1m00p6rBBNp/XqXifeRcG7BKpkdF7kl4+2tZY=";
   };
 
   nativeBuildInputs = [
