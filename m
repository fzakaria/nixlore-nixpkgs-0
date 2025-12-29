From: "Mk Safavi" <50653293+mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wprs: 0-unstable-2025-09-05 -> 0-unstable-2025-10-04
Date: Mon, 29 Dec 2025 02:53:50 +0000
Message-ID: <474946.patch.a9c4353372a7@nixpkgs.nixlore.dev>
In-Reply-To: <474946@nixpkgs.nixlore.dev>
References: <474946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474946/commits/a9c4353372a7e50a796272a9d93956448a694b40
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wprs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wp/wprs/package.nix b/pkgs/by-name/wp/wprs/package.nix
index 9643140ca8d5..959c9ab63e39 100644
--- a/pkgs/by-name/wp/wprs/package.nix
+++ b/pkgs/by-name/wp/wprs/package.nix
@@ -10,13 +10,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "wprs";
-  version = "0-unstable-2025-09-05";
+  version = "0-unstable-2025-10-04";
 
   src = fetchFromGitHub {
     owner = "wayland-transpositor";
     repo = "wprs";
-    rev = "1eb482e0f80cc84a3ee55f7cda99df9bea6573af";
-    hash = "sha256-+m0gXQQa2NkUFNXfGPCwHTlyTFOw1nfjrUBgSD5iGMo=";
+    rev = "e8bce459839ab0c3cab256d700ca62a19327839f";
+    hash = "sha256-6ykqj28UC29AwvWkK9/G+YNhtdL7kgjJq1F1uDIFAXs=";
   };
 
   nativeBuildInputs = [
