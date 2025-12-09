From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaidan: 0.13.0-unstable-2025-12-03 -> 0.13.0-unstable-2025-12-09
Date: Tue, 09 Dec 2025 11:07:16 +0000
Message-ID: <469259.patch.8e25458130c2@nixpkgs.nixlore.dev>
In-Reply-To: <469259@nixpkgs.nixlore.dev>
References: <469259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469259/commits/8e25458130c2b78b83a2643c3be2dfc0aff99d96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaidan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index db66a12f88a8..c00b4a851efb 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaidan";
-  version = "0.13.0-unstable-2025-12-03";
+  version = "0.13.0-unstable-2025-12-09";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "network";
     repo = "kaidan";
-    rev = "f9d9d236aa0fc584771524c1078ab899a9cd5822";
-    hash = "sha256-O3L3VEB7HsPYF0FyJtma98SlxgFIADZd/uhfJyEucGQ=";
+    rev = "d160f34ce1fecb39f4c71530cf2d4ba57bfbd6f4";
+    hash = "sha256-/Nt6XjauaVKdLSZglk3qfd0wxW/VpwzMnVwuF/jGP0s=";
   };
 
   patches = [
