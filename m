From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-extension-manager: 0.6.3 -> 0.6.5
Date: Thu, 13 Nov 2025 03:38:19 +0000
Message-ID: <461137.patch.58a652a55f52@nixpkgs.nixlore.dev>
In-Reply-To: <461137@nixpkgs.nixlore.dev>
References: <461137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461137/commits/58a652a55f52e30d39fbe54a18125973fdb66e17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-extension-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-extension-manager/package.nix b/pkgs/by-name/gn/gnome-extension-manager/package.nix
index efb881ec34b8..610295908e8a 100644
--- a/pkgs/by-name/gn/gnome-extension-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-extension-manager/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-extension-manager";
-  version = "0.6.3";
+  version = "0.6.5";
 
   src = fetchFromGitHub {
     owner = "mjakeman";
     repo = "extension-manager";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-d9MmDDtxRDw+z5DqtnsKAWf5fw62CPkhrkGILiVjtzM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AlhY+jrHU09IhivJlU4A5v9w8NX//Z9ZIBjfz7gsvrM=";
   };
 
   nativeBuildInputs = [
