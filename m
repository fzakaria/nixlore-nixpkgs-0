From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-umbriel: 0-unstable-2026-11-18 -> 0-unstable-2026-12-01
Date: Sat, 21 Nov 2026 21:13:48 +0000
Message-ID: <591480.patch.e274745f2edf@nixpkgs.nixlore.dev>
In-Reply-To: <591480@nixpkgs.nixlore.dev>
References: <591480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591480/commits/e274745f2edf80eddf87b3c0f447c3abe8bc028c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
index 38affededb95..d1d6401d407f 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
@@ -31,7 +31,7 @@
 }:
 stdenv.mkDerivation {
   pname = "xdg-desktop-portal-umbriel";
-  version = "0-unstable-2026-11-18";
+  version = "0-unstable-2026-12-01";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,8 +40,8 @@ stdenv.mkDerivation {
     owner = "noctalia-dev";
     repo = "xdg-desktop-portal-umbriel";
     # No tagged releases yet
-    rev = "32b8ee4ff0675c3f819c13b3f4b8651c1b887a43";
-    hash = "sha256-7VbiRCkqW8buIC7YXzWHnoS0w4qVUwbxlcsrA2OsvUU=";
+    rev = "f3803323d16fb61b64784444e7c97047c50cd718";
+    hash = "sha256-gizUcoVrTjY6rUauXpWc6PecS1LgZ/eOv2N1OWsOLkQ=";
   };
 
   nativeBuildInputs = [
