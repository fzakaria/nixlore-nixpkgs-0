From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdio-tools: 1.3.1 -> 1.3.2
Date: Tue, 14 Apr 2026 07:50:58 +0000
Message-ID: <509846.patch.dc3537c996bf@nixpkgs.nixlore.dev>
In-Reply-To: <509846@nixpkgs.nixlore.dev>
References: <509846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509846/commits/dc3537c996bfd62a8f7f57563fa384614b75d21e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdio-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/mdio-tools/package.nix b/pkgs/by-name/md/mdio-tools/package.nix
index 4f797a0fdbc0..e260f660c8b0 100644
--- a/pkgs/by-name/md/mdio-tools/package.nix
+++ b/pkgs/by-name/md/mdio-tools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mdio-tools";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "wkz";
     repo = "mdio-tools";
     tag = finalAttrs.version;
-    hash = "sha256-NomChJrYwMDPXNw5r2p11kGfYUvJBHCdLXy1SA8kOaM=";
+    hash = "sha256-QjBNVXrhIfz9l7ysbHlldCP6VknWolvIs4qCGUOCWx8=";
   };
 
   nativeBuildInputs = [
