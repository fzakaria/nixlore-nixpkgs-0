From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2026-08-16 -> 0.1-unstable-2026-10-10
Date: Sat, 17 Oct 2026 16:47:14 +0000
Message-ID: <575328.patch.6bcff8871182@nixpkgs.nixlore.dev>
In-Reply-To: <575328@nixpkgs.nixlore.dev>
References: <575328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575328/commits/6bcff88711822859f663fb9ce237da4674f3dc44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index 769c815f2e2e..289c993c9f5a 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2026-08-16";
+  version = "0.1-unstable-2026-10-10";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "f60cdc3da1828a11debb289def9a7001fa32a8c6";
-    hash = "sha256-PDksslME/hkeMDZBnW9kNi0uDAQaPntjNu39pNVHOe4=";
+    rev = "107f65c97d6aad1f5a839d40b094ea261d7a1b26";
+    hash = "sha256-XkliIz+kosPvx/djZxvSxGudT8wid3WkvX7t6iy6G90=";
   };
 
   nativeBuildInputs = [
