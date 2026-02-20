From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2026-02-12 -> 11.7-unstable-2026-02-20
Date: Fri, 20 Feb 2026 14:28:13 +0000
Message-ID: <492479.patch.d72f6b9c625a@nixpkgs.nixlore.dev>
In-Reply-To: <492479@nixpkgs.nixlore.dev>
References: <492479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492479/commits/d72f6b9c625a154570440c37b17c63a5507a5861
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 55f18669f618..1f6f75f1a1db 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2026-02-12";
+  version = "11.7-unstable-2026-02-20";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "7ce9e00589f550f9abc30c84e163c34ed1f511fe";
-    hash = "sha256-gcOFlW5usE7oBqFAmOCEVoXTQNCbMQ0jPR3roN5ZcPk=";
+    rev = "d4abc485036d30b65bc80ef041690a1d1fc371c8";
+    hash = "sha256-nJskuS4WM58na0ohsNppqKiOLa98TInXkaWvPzhctoY=";
   };
 
   buildInputs =
