From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] obs-move-transition: 3.2.1-unstable-2026-10-04 -> 3.2.2
Date: Sun, 06 Dec 2026 14:32:32 +0000
Message-ID: <598327.patch.f3bfbb3f4d4a@nixpkgs.nixlore.dev>
In-Reply-To: <598327@nixpkgs.nixlore.dev>
References: <598327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598327/commits/f3bfbb3f4d4a2f7ec2b40816d842bd4aa8b5e029
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/obs-move-transition/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix
index 02bfeeaccec4..349206ac1143 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-move-transition";
-  version = "3.2.1-unstable-2026-10-04";
+  version = "3.2.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-move-transition";
-    rev = "64590490d87d93cc03baf0b35b90709468d9fb03";
-    hash = "sha256-GOXNUwA2ASzDHMjsXSdUYQzqOtEBwmrr3oz5TXueKjY=";
+    tag = finalAttrs.version;
+    hash = "sha256-CIKqOhMLiDXIn4oXfbrAf8qMnvIF+zM6XAupDNTojg8=";
   };
 
   nativeBuildInputs = [ cmake ];
